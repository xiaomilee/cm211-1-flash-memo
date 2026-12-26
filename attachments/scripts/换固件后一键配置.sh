#!/system/bin/sh
# CM211-1 / S905L3B 换刷 slimbox ATV9 后的恢复脚本
# 使用前先把以下 3 个 APK 放到 U 盘或 /sdcard/Download/：
#   SmartTube_stable_32.99_armeabi-v7a.apk
#   CleanYourTV.apk
#   cmfa-2.11.39-meta-armeabi-v7a-release.apk
# 用法：
#   adb push 换固件后一键配置.sh /data/local/tmp/setup.sh
#   adb shell sh /data/local/tmp/setup.sh
# 或本地：sh /sdcard/Download/setup.sh

APK_DIR=/sdcard/Download
SUB="在此填入你的 Clash 订阅地址"

echo "[1/7] 校准时间与 NTP（避免 YouTube TLS 证书报错）"
date 122616482026.00 2>/dev/null
settings put global ntp_server ntp.aliyun.com
settings put global auto_time 1
settings put global http_proxy :0

echo "[2/7] 保持网络 ADB 5555 开启"
setprop service.adb.tcp.port 5555
stop adbd 2>/dev/null
start adbd 2>/dev/null

echo "[3/7] 关闭动画缩放"
settings put global window_animation_scale 0
settings put global transition_animation_scale 0
settings put global animator_duration_scale 0

echo "[4/7] 安装 SmartTube / CleanYourTV / Clash Meta（32 位 armeabi-v7a）"
for apk in SmartTube_stable_32.99_armeabi-v7a.apk CleanYourTV.apk cmfa-2.11.39-meta-armeabi-v7a-release.apk; do
  if [ -f "$APK_DIR/$apk" ]; then
    pm install -r "$APK_DIR/$apk" || echo "install failed: $apk"
  else
    echo "missing: $APK_DIR/$apk"
  fi
done

echo "[5/7] 写入 CleanYourTV 桌面配置并设为默认 Home"
mkdir -p /sdcard/Android/data/com.gathin.tvhome/files
cat > /sdcard/Android/data/com.gathin.tvhome/files/config.json <<'EOF'
{
  "dock_apps": ["org.smarttube.stable", "com.ant.store.appstore", "com.xiaobaifile.tv"],
  "hidden_apps": ["com.tvpusher.gklauncher", "com.xiaodianshi.tv.yst", "com.iflytek.xiri", "com.fiberhome.factorytest"],
  "columns": 4,
  "rows_below_dock": 1,
  "fill_dock": false,
  "reduced_motion": true,
  "background_color": "#000000",
  "wallpaper": false
}
EOF
cmd package set-home-activity --user 0 com.gathin.tvhome/.MainActivity 2>/dev/null

echo "[6/7] 仅禁用常见运营商增值/广告服务（不禁用蓝牙，避免遥控失效）"
for p in \
  com.tvpusher.gklauncher \
  com.xiaodianshi.tv.yst \
  com.fiberhome.fhnotice \
  com.fiberhome.fhremotedebugserver \
  com.fiberhome.factorytest \
  com.iflytek.xiri \
  com.iflytek.xiri2.system \
  com.android.managedprovisioning; do
  pm disable-user --user 0 "$p" 2>/dev/null
done
pm trim-caches 200M

echo "[7/7] 导入 Clash 订阅（需先打开 Clash Meta 一次）"
echo "adb shell am start -a android.intent.action.VIEW -d 'clash://install-config?url=http%3A%2F%2F47.88.6.180%2Fsub%2Faliyun.yaml&name=aliyun&type=url'"
echo "提示：若 Clash VPN 下节点连不上，执行 修复Clash路由.sh"
echo "DONE"
