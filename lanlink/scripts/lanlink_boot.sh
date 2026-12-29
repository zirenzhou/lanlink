#!/bin/sh
[ -f /jffs/configs/dnsmasq.d/lanlink.conf ] || exit 0
/bin/sh /koolshare/scripts/lanlink_config.sh boot || logger -t LANLink 'boot sync failed'
