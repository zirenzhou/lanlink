#!/bin/sh
# A single locked writer for the Software Center, boot hook and cron.
set -eu
export PATH=/koolshare/bin:/bin:/usr/bin:/sbin:/usr/sbin LC_ALL=C
umask 077
K=/koolshare/scripts
D=/jffs/lanlink
T=/tmp/lanlink-runtime
C=/jffs/configs/dnsmasq.d/lanlink.conf
A=/proc/net/arp
L=/var/lib/misc/dnsmasq.leases
PID=/var/run/dnsmasq.pid
F=/etc/dnsmasq.conf
job='* * * * * /bin/sh /koolshare/scripts/lanlink_config.sh tick'
api=0
if [ "$#" = 2 ] && [ "$1" = local ];then
 http_response(){ printf '%s\n' "$1"; }
 set -- 0 rpc "$2"
 api=1
elif [ "$#" = 3 ] && [ "$2" = rpc ]; then
 case "$1" in ''|*[!0-9]*)exit 1;;esac
 # Firmware base.sh can return 1 when its optional /tmp/.xt is absent.
 [ -r /koolshare/scripts/base.sh ] || exit 1
 . /koolshare/scripts/base.sh || :
 type http_response >/dev/null 2>&1 || exit 1
 api=1
fi
die(){
 if [ "$api" = 1 ];then http_response "ERR$1";else echo "lanlink: $1" >&2;fi
 exit 1
}
[ ! -L "$T" ] && [ ! -L "$D" ] && [ ! -L "$C" ] || die path
[ -d "$T" ] || mkdir -m 755 "$T" || die path
[ "$(ls -nd "$T"|awk '{print $3}')" = 0 ] || die path
exec 8>"$T/lock"; flock -n 8 || die busy
lan=$(nvram get lan_ipaddr)
[ "$(nvram get lan_netmask)" = 255.255.255.0 ] || die lan
[ -d "$D" ] || die path
M=$D/maps
H=$T/hosts
[ -f "$M" ] && [ ! -L "$M" ] || die path
# Preserve an already loaded 1.x addn-hosts path, without restarting DNS.
# The offline installer may remove that directory. Restore the file on the next sync.
if [ -f "$C" ] && [ "$(cat "$C")" = 'addn-hosts=/tmp/lanlink/hosts' ];then
 H=/tmp/lanlink/hosts
 [ ! -L /tmp/lanlink ] && [ ! -L "$H" ] || die path
 [ -d /tmp/lanlink ] || mkdir -m 755 /tmp/lanlink || die path
 [ "$(ls -nd /tmp/lanlink | awk '{print $3}')" = 0 ] || die path
fi
inc="addn-hosts=$H"
if [ -f "$C" ];then [ "$(cat "$C")" = "$inc" ] || die occupied;fi
trap 'rm -f "$T/in" "$T/new" "$T/req" "$T/reply" "$T/old" "$D/pending"' EXIT
resolve(){
 leases=$L;[ -f "$leases" ] || leases=/dev/null
 awk -v lan="$lan" -v mode="$1" -v now="$(date +%s)" -f "$K/lanlink.awk" "$leases" "$A" "$2"
}
rev(){ sha256sum "$M"|awk '{print $1}'; }
active(){
 [ -s "$PID" ] || return 1
 p=$(cat "$PID")
 case "$p" in ''|0|1|*[!0-9]*)return 1;;esac
 [ "$(cat "/proc/$p/comm" 2>/dev/null)" = dnsmasq ]
}
signal_dns(){ active && kill -HUP "$p"; }
restart_dns(){
 prev=$(cat "$PID" 2>/dev/null||:)
 service restart_dnsmasq >/dev/null 2>&1 || return 1
 n=0
 while [ "$n" -lt 15 ];do
  sleep 1
  if active && [ "$prev" != "$p" ];then return 0;fi
  n=$((n+1))
 done
 return 1
}
check(){
 timeout -t 3 nslookup "$1" 127.0.0.1 2>/dev/null |awk '/^Name:/{found=1;next}found&&/^Address/{for(i=2;i<=NF;i++)if($i~/^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$/){print $i;exit}}'
}
schedule(){
 if awk -F '[|]' 'NR==1&&$0=="paused"{exit} $4~/:/&&(NF==4||$5=="1"){live=1} END{exit !live}' "$M";then cru a lanlink "$job" >/dev/null
 else cru d lanlink >/dev/null 2>&1||:;fi
}
render(){
 resolve "${2:-hosts}" "$1" > "$T/new" || die invalid
 chmod 644 "$T/new"
}
publish(){
 if [ -f "$H" ] && cmp -s "$T/new" "$H";then return;fi
 if [ -f "$H" ];then cp "$H" "$T/old";else : > "$T/old";fi
 mv "$T/new" "$H"
 if ! signal_dns;then chmod 644 "$T/old";mv "$T/old" "$H";return 1;fi
}
save(){
 grep -qxF 'conf-dir=/jffs/configs/dnsmasq.d' "$F" || die include
 render "$T/in" input
 cp "$T/in" "$D/pending"
 if [ ! -f "$C" ];then
  if [ ! -s "$T/new" ];then
   # An empty, paused or fully disabled set needs no service restart.
   if awk -F '[|]' 'NR==1&&$0=="paused"{exit} $5=="1"{live=1} END{exit !live}' "$T/in";then die missing;fi
   mv "$D/pending" "$M"
   schedule || die cron
   return 0
  fi
  active || die dns
  mv "$T/new" "$H"
  printf '%s\n' "$inc" > "$D/include"
  chmod 644 "$D/include"
  dnsmasq --test -C "$D/include" >/dev/null 2>&1 || die syntax
  mv "$D/include" "$C"
  if ! dnsmasq --test -C "$F" >/dev/null 2>&1;then rm -f "$C";die syntax;fi
  read -r first host < "$H"
  if ! restart_dns || [ "$(check "$host")" != "$first" ];then
   rm -f "$C"; : > "$H"
   if ! active;then restart_dns || die recover;else signal_dns || die recover;fi
   die rollback
  fi
 else
  publish || die dns
 fi
 mv "$D/pending" "$M"
 schedule || die cron
}
status(){
 enabled=0;[ ! -f "$C" ] || enabled=1
 running=1
 [ "$(head -n 1 "$M")" != paused ] || running=0
 printf '%s|%s|%s|%s\n' "$lan" "$(rev)" "$enabled" "$running"
 resolve state "$M" || return 1
 echo '#'
 resolve clients /dev/null || return 1
 echo '#'
 if [ -f "$H" ] && [ "$enabled" = 1 ];then cat "$H";fi
}
if [ "$api" = 0 ];then
 case "$1" in
  boot|tick|restore)
   if [ "$1" = restore ];then
    if [ -e /tmp/lanlink/install.sh ];then exit 0;fi
    cru d lanlink_restore >/dev/null 2>&1 || :
   fi
   [ -f "$C" ] || exit 0
   if [ "$1" = boot ];then schedule;fi
   render "$M";publish || die dns;;
  remove)
   if [ -f "$C" ];then
    mv "$C" "$D/removed"
    if ! restart_dns;then mv "$D/removed" "$C";active || restart_dns || die recover;die rollback;fi
    rm -f "$D/removed"
   fi
   cru d lanlink >/dev/null 2>&1||:;cru d lanlink_restore >/dev/null 2>&1||:;;
  *) exit 1;;
 esac
 exit 0
fi
case "$3" in ''|*[!A-Za-z0-9+/=]*)die invalid;;esac
[ "${#3}" -le 24576 ] || die invalid
printf '%s\n' "$3" |base64 -d > "$T/req" || die invalid
# Reject any data that would be normalized or truncated by text tools.
tr -cd 'a-zA-Z0-9.:\n|-' < "$T/req" > "$T/in"
cmp -s "$T/req" "$T/in" || die invalid
op=$(head -n 1 "$T/req")
case "$op" in
 list2) status > "$T/reply" || die invalid;;
 save2\|*)
  [ "${op#*|}" = "$(rev)" ] || die stale
  sed '1d' "$T/req" > "$T/in"
  if [ "$(head -n 1 "$T/in")" = paused ];then die refresh;fi
  save
  status > "$T/reply" || die invalid;;
 list|save\|*)die refresh;;
 *)die invalid;;
esac
http_response "OK$(base64 < "$T/reply"|tr -d '\n')"
