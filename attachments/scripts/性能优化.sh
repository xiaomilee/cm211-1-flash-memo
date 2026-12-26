#!/system/bin/sh
# CM211-1 Android 9 (9-YYDS) 性能优化脚本
# 用法：adb push 性能优化.sh /data/local/tmp/opt.sh && adb shell sh /data/local/tmp/opt.sh
# 说明：只禁用运营商增值/空转服务与动画，不改动桌面和 SmartTube；恢复见 还原桌面命令.txt

echo "[1/4] 禁用蓝牙崩溃源、讯飞语音、厂商后台与无用系统服务"
for p in \
  com.android.bluetooth \
  com.droidlogic.BluetoothRemote \
  com.iflytek.bt.auto \
  com.iflytek.xiri \
  com.iflytek.xiri2.system \
  com.droidlogic.inputmethod.remote \
  com.fiberhome.factorytest \
  com.fiberhome.systembrocasttranslation \
  com.fiberhome.fhnotice \
  com.fiberhome.fhremotedebugserver \
  com.android.se \
  com.android.keychain \
  com.android.managedprovisioning \
  com.tvpusher.gklauncher \
  com.xiaodianshi.tv.yst; do
  pm disable-user --user 0 "$p" 2>/dev/null
  am force-stop "$p" 2>/dev/null
done

echo "[2/4] 停止无 WiFi 硬件却空转轮询的 HAL 服务与运营商守护"
setprop ctl.stop wifi_preload
setprop ctl.stop wificond
setprop ctl.stop wifi_hal_legacy
setprop ctl.stop vendor.wifi_hal_legacy
setprop ctl.stop xirisvc
pkill -f libpcapcmcc.so 2>/dev/null
pkill -f ky_stb 2>/dev/null
pkill -f xirisvc 2>/dev/null

echo "[3/4] 关闭窗口/切换/动画缩放，清理缓存与日志"
settings put global window_animation_scale 0
settings put global transition_animation_scale 0
settings put global animator_duration_scale 0
pm trim-caches 200M
logcat -c

echo "[4/4] 回到 CleanYourTV 桌面"
am start -a android.intent.action.MAIN -c android.intent.category.HOME -n com.gathin.tvhome/.MainActivity
echo "DONE"
