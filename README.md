# CM211-1 刷机对话备忘录

中国移动魔百和 CM211-1（Amlogic S905L3B）从刷飞牛 fnOS 到实刷安卓 TV、调优 SmartTube/Clash 并落地双路 RTSP 监控的完整对话记录与技术沉淀，覆盖 2026-10-25 ~ 2026-12-26。

## 内容

- [`CM211-1-刷机对话备忘录.md`](./CM211-1-刷机对话备忘录.md)：主备忘录，含时间线、完整刷机命令、DTB 选择、固件校验值、线刷步骤、踩坑清单、性能调优、SmartTube/Clash/RTSP 实机复盘与决策依据。
- [`attachments/刷机说明.md`](./attachments/刷机说明.md)：安卓 TV 线刷材料包的操作说明（原样归档）。
- [`attachments/SHA256SUMS.txt`](./attachments/SHA256SUMS.txt)：全流程固件 / 工具 / APK 的完整 SHA-256 校验清单。
- [`attachments/scripts/`](./attachments/scripts/)：可复用脚本、配置与说明文本：
  - `新固件-性能优化.sh` / `新固件-恢复命令.txt`：当前 slimBOXtv 9.10 固件的性能调优与一键还原。
  - `换固件后一键配置.sh`：换固件后批量恢复时间/NTP、ADB、SmartTube/CleanYourTV/Clash Meta、桌面与禁用包。
  - `性能优化.sh` / `还原桌面命令.txt` / `修复Clash路由.sh`：烽火 Android 9 改包时期的处理脚本。
  - `cleanyourtv-config.json`：CleanYourTV 适配配置（避免默认 Dock 引用不存在应用导致崩溃）。
  - `SmartTube-1080p设置说明.txt`：SmartTube 视频预设 1080p30 AVC 的设置与回退方法。
  - `RTSP-监控说明.txt`：院子/车库两路 RTSP 地址、VLC 一键拉起与 OpenIPC Decoder 并排操作。

## 一句话速览

- **fnOS 已成功固化 eMMC**（`192.168.2.153:5666`），免拆机免短接路径：`adb root → Rufus DD 写 U 盘 → adb reboot update → fnnas-install 选 DTB 127 → /dev/mmcblk2 (btrfs)`；因硬件天花板卡顿，后转向安卓 TV。
- **最终运行固件**：slimBOXtv 9.10 原生 ATV9（`[ATV桌面]S905L3B通刷ATV9原生固件2024.img`，SHA-256 `59e6d6f3…b721c15f5`），Android 9 / `armeabi-v7a` / ADB 直接 root，保留 Emotn UI 桌面。
- **关键调优**：停掉无 WiFi 硬件的 HAL 空转（100% 单核）与蓝牙崩溃循环（HAL 54% + 每 4~9 秒 SIGABRT），禁用 5 个无用大件并关闭动画，CPU idle 209% → 359%、load 5.22 → 2.83。
- **SmartTube 卡顿真凶**：默认自动选流拿到 4K/VP9，3840×2160 图层缩到 1080p 占满 4 核；改「视频预设 = 1080p 30fps AVC」后播放总 CPU ~300% → ~110–130%，画面正常。
- **Clash Meta**：订阅 `aliyun-Home.yaml`，tun 模式加 `table 100` 直连路由解决节点 `47.88.6.180` 回环，并校准 NTP 时间修复 TLS 证书错误。
- **双路 RTSP 监控**：VLC 3.6.0（32 位）+ OpenIPC Decoder（免费开源，Grid 并排），院子 `rtsp://192.168.2.6:44509/d329823b1d66d16f` 与车库 `rtsp://159:<密码>@192.168.2.73:8554/ch3` 均实测出画面。
- **关键辨析**：U 盘启动再转 eMMC 只有 fnOS 可行；安卓 TV 必须 A-A 双公头线 + 拆机短接线刷；USB-TTL 线只能串口调试。

> 大体积固件镜像（1~2GB）与 APK 均保存在本地桌面材料包 `C:\Users\LEE\Desktop\CM211-1安卓TV刷机\`，不在本仓库分发，仅归档说明与 SHA-256 校验值。刷机有风险，操作前请自行备份数据；本仓库仅为个人技术记录，不涉及任何厂商官方固件分发。
