#!/bin/sh
set -eu
export PATH=/koolshare/bin:/bin:/usr/bin:/sbin:/usr/sbin
umask 077
cd "$(dirname "$0")"
K=/koolshare
D=/jffs/lanlink
[ "$(cat "$K/.valid" 2>/dev/null)" = hnd ] && [ -d "$K/init.d" ] && [ -f "$K/scripts/base.sh" ] && [ "$(nvram get jffs2_scripts)" = 1 ] || { echo '需要 HND 软件中心及 JFFS 脚本支持';exit 1; }
[ "$(nvram get lan_netmask)" = 255.255.255.0 ] && grep -qxF 'conf-dir=/jffs/configs/dnsmasq.d' /etc/dnsmasq.conf || { echo '请检查主网 /24 和 dnsmasq.d 支持';exit 1; }
for x in awk base64 cru dbus flock nslookup timeout sha256sum dnsmasq service cmp;do which "$x" >/dev/null || { echo "缺少 $x";exit 1; };done
for x in scripts/*.sh uninstall.sh;do sh -n "$x";done
[ ! -L "$D" ] && [ ! -L /tmp/lanlink-runtime ] && [ ! -L "$D/maps" ] || exit 1
if [ ! -f "$K/scripts/lanlink_config.sh" ] && [ -e /jffs/configs/dnsmasq.d/lanlink.conf ];then echo '已存在同名 DNS 文件，取消安装';exit 1;fi
version=$(cat version)
mkdir -p "$D";chmod 700 "$D"
[ -f "$D/maps" ] || : > "$D/maps"
for x in scripts/lanlink_boot.sh scripts/lanlink.awk scripts/lanlink_config.sh webs/Module_lanlink.asp res/icon-lanlink.png uninstall.sh;do
 dest=$K/$x
 [ "$x" != uninstall.sh ] || dest="$K/scripts/uninstall_lanlink.sh"
 cp "$x" "$dest.new"
 case "$x" in *.sh)chmod 755 "$dest.new";;*)chmod 644 "$dest.new";;esac
 mv "$dest.new" "$dest"
done
ln -sf "$K/scripts/lanlink_boot.sh" "$K/init.d/V96lanlink.sh"
# Older releases put hosts in the directory the package manager removes.
# Repair only that legacy path after a software-center upgrade has finished.
if [ "$PWD" = /tmp/lanlink ] && [ "$(cat /jffs/configs/dnsmasq.d/lanlink.conf 2>/dev/null || :)" = addn-hosts=/tmp/lanlink/hosts ];then
 cru a lanlink_restore '* * * * * /bin/sh /koolshare/scripts/lanlink_config.sh restore' >/dev/null
fi
dbus set softcenter_module_lanlink_name=lanlink
dbus set 'softcenter_module_lanlink_title=内网直达'
dbus set 'softcenter_module_lanlink_description=给局域网设备绑定域名，IP 变化时自动更新本地解析。'
dbus set "softcenter_module_lanlink_version=$version"
dbus set softcenter_module_lanlink_install=1
echo '内网直达安装完成。'
