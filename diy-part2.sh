#!/bin/bash
#
# Copyright (c) 2019-2020 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part2.sh
# Description: OpenWrt DIY script part 2 (After Update feeds)
#

# Modify default IP
#sed -i 's/192.168.1.1/192.168.50.5/g' package/base-files/files/bin/config_generate

sed -i 's/192.168.1.1/192.168.0.250/g' package/base-files/files/bin/config_generate
sed -i 's/UTC/Asia\/Shanghai/g' package/base-files/files/bin/config_generate
rm -rf package/feeds/packages/smartdns
rm -rf package/feeds/luci/luci-app-smartdns
#sed -i 's/modprobe ksmbd/sleep 3 \&\& modprobe ksmbd/g' package/feeds/packages/ksmbd-tools/files/ksmbd.init
#sed -i 's/a910c55d9e6924775e00504eddd00b49788603af29d0772cb9fb6722c189f628/694960bd0c01de8c4dba0087515343875e6b29bc11bb6b663b8499c66fe0f842/g' package/kernel/ksmbd/Makefile
