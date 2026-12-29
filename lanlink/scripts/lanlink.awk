# Inputs: current dnsmasq leases, ARP table, then the plugin's own records.
# The firmware may store lease time as seconds remaining or as unix time.
function ipv4(ip,  a,n,i) {
 n=split(ip,a,".")
 if(n!=4)return 0
 for(i=1;i<=4;i++)if(a[i]!~/^[0-9]+$/||a[i]+0>255||a[i]~/^0[0-9]/)return 0
 return index(ip,prefix)==1 && a[4]>0 && a[4]<255
}
function mac(m,  a,i){
 if(split(m,a,":")!=6||a[1]!~/[02468ACE]$/||m=="00:00:00:00:00:00")return 0
 for(i=1;i<=6;i++)if(a[i]!~/^[A-F0-9][A-F0-9]$/)return 0
 return 1
}
function domain(h,  a,i,n){
 n=split(h,a,".")
 if(length(h)>253||n<2||a[n]!~/[a-z]/||h~/^(localhost|router\.asus\.com|www\.asusrouter\.com|asusrouter\.com|router\.asus\.net)$/)return 0
 for(i=1;i<=n;i++)if(length(a[i])>63||a[i]!~/^[a-z0-9-]+$/||a[i]~/^-|-$|^xn--$/)return 0
 return 1
}
function unique(old,v){return old==""||old==v?v:"!"}
function lookup(m,  ip){
 ip=lease[m]
 if(!ip)ip=peer[m]
 if(ip=="!"||owner[ip]=="!"||seen[ip]=="!"||(owner[ip]&&owner[ip]!=m)||(seen[ip]&&seen[ip]!=m))return "!"
 return ip
}
BEGIN{prefix=lan;sub(/[0-9]+$/,"",prefix)}
FILENAME==ARGV[1] {
 m=toupper($2); ip=$3
 if(!ipv4(ip)||ip==lan||!mac(m)||$1!~/^[0-9]+$/||($1>1000000000&&$1<=now))next
 lease[m]=unique(lease[m],ip); owner[ip]=unique(owner[ip],m)
 devices[m]=1; next
}
FILENAME==ARGV[2] {
 m=toupper($4); ip=$1
 if($6!="br0"||$3!~/^0x0*[26]$/||!mac(m)||!ipv4(ip)||ip==lan)next
 peer[m]=unique(peer[m],ip); seen[ip]=unique(seen[ip],m)
 devices[m]=1; next
}
{
 if(mode=="clients")next
 # Keep old suspended mappings inactive until the user enables individual rows.
 if(mode!="input"&&FNR==1&&$0=="paused"){paused=1;next}
 fields=split($0,a,/[|]/)
 old=(fields==4 && mode!="input")
 if(++count>48 || (!old&&(fields!=5||a[5]!~/^[01]$/)) || !domain(a[1])||used[a[1]]++||a[2]!~/^https?$/||a[3]!~/^[1-9][0-9]*$/||a[3]+0>65535)exit 2
 k=a[4];on=old?1:a[5]
 if(old&&k==lan)k="ROUTER"
 if(k=="ROUTER")ip=lan
 else if(mac(k))ip=lookup(k)
 else if(old&&ipv4(k))ip=k
 else exit 2
 if(mode=="state")print a[1] "|" a[2] "|" a[3] "|" k "|" on "|" ip
 else if(!paused && on==1 && ip!="" && ip!="!")print ip " " a[1]
}
END{if(mode=="clients")for(m in devices){ip=lookup(m);if(ip!=""&&ip!="!")print m "|" ip}}
