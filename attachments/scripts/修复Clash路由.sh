#!/system/bin/sh
# 修复 CMFA VPN 模式下 Mihomo 出站连节点被 tun0 回环的问题
# 盒子重启后，如 Clash 显示运行中但节点超时，通过 ADB root 执行：
#   adb root && adb shell sh /data/local/tmp/fix_route.sh
# 或直接在盒子上执行本脚本

ip route add default via 192.168.2.1 dev eth0 table 100 2>/dev/null
ip rule add to 47.88.6.180/32 lookup 100 priority 100 2>/dev/null
date 122616482026.00 2>/dev/null
settings put global ntp_server ntp.aliyun.com
settings put global auto_time 1
echo "ROUTE_OK"
ip rule | head -3
