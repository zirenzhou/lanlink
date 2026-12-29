#!/bin/sh
set -eu
export PATH=/koolshare/bin:/bin:/usr/bin:/sbin:/usr/sbin
K=/koolshare
/bin/sh "$K/scripts/lanlink_config.sh" remove
rm -f "$K/init.d/V96lanlink.sh" "$K/webs/Module_lanlink.asp" "$K/res/icon-lanlink.png" "$K/scripts/lanlink_config.sh" "$K/scripts/lanlink_boot.sh" "$K/scripts/lanlink.awk"
for key in name title description version install;do dbus remove "softcenter_module_lanlink_$key" || :;done
if [ ! -L /tmp/lanlink-runtime ];then
 rm -f /tmp/lanlink-runtime/hosts /tmp/lanlink-runtime/lock
 rmdir /tmp/lanlink-runtime 2>/dev/null || :
fi
if [ ! -L /tmp/lanlink ];then rm -f /tmp/lanlink/hosts /tmp/lanlink/lock;fi
rm -f /jffs/lanlink/removed
echo '已卸载。映射备份保留在 /jffs/lanlink/maps，重新安装后保存一次即可恢复。'
rm -f "$K/scripts/uninstall_lanlink.sh"
