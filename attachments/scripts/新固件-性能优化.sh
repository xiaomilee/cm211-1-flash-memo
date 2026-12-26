#!/system/bin/sh
# slimBOXtv 9.10 (E900V22C-3B) 性能优化脚本，保留 Emotn UI (com.oversea.aslauncher) 桌面
# 用法：adb push 新固件-性能优化.sh /data/local/tmp/opt.sh && adb shell sh /data/local/tmp/opt.sh
# 重启后 setprop 停止的服务会恢复，重跑一次即可；pm disable-user 的禁用是持久的

echo "[1/4] 停止无 WiFi 硬件却空转的 HAL（重启后需重跑）"
setprop ctl.stop vendor.wifi_hal_legacy
setprop ctl.stop wifi_preload
setprop ctl.stop wificond

echo "[2/4] 停止蓝牙 HAL 并禁用 4 秒崩溃循环的 com.android.bluetooth"
# 注意：此步会让蓝牙遥控失效（红外/HDMI CEC 不受影响），需要时用 恢复命令.txt 还原
setprop ctl.stop vendor.bluetooth-1-0
pm disable-user --user 0 com.android.bluetooth
am force-stop com.android.bluetooth

echo "[3/4] 停用未使用的大件（原生 TV 桌面 / Google 语音搜索 / Play 商店 / slimbox 抽屉）"
for p in com.google.android.tvlauncher com.google.android.katniss com.android.vending org.cyanogenmod.appdrawer com.google.android.tvrecommendations; do
  pm disable-user --user 0 "$p" 2>/dev/null
  am force-stop "$p" 2>/dev/null
done

echo "[4/4] 关闭动画 + 清缓存"
settings put global window_animation_scale 0
settings put global transition_animation_scale 0
settings put global animator_duration_scale 0
pm trim-caches 300M
logcat -c
echo "DONE; loadavg: $(cat /proc/loadavg)"
