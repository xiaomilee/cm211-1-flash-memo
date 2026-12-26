# CM211-1 刷机对话备忘录

中国移动魔百和 CM211-1（Amlogic S905L3B）从刷飞牛 fnOS 到评估换安卓 TV 看 YouTube 的完整对话记录与技术沉淀，覆盖 2026-10-25 ~ 2026-12-26。

## 内容

- [`CM211-1-刷机对话备忘录.md`](./CM211-1-刷机对话备忘录.md)：主备忘录，含时间线、完整刷机命令、DTB 选择、固件校验值、线刷步骤、踩坑清单与决策依据。
- [`attachments/刷机说明.md`](./attachments/刷机说明.md)：安卓 TV 线刷材料包的操作说明（原样归档）。
- [`attachments/SHA256SUMS.txt`](./attachments/SHA256SUMS.txt)：安卓 TV 固件 / 工具 / SmartTube APK 的 SHA-256 校验清单（原样归档）。

## 一句话速览

- **fnOS 已成功固化 eMMC**（`192.168.2.153:5666`），免拆机免短接路径：`adb root → Rufus DD 写 U 盘 → adb reboot update → fnnas-install 选 DTB 127 → /dev/mmcblk2 (btrfs)`。
- **fnOS 卡顿**源于 S905L3B 硬件天花板，随后转向安卓 TV + SmartTube 看 YouTube。
- **材料包已备齐**（2.4GB，未放入本仓库，仅归档说明与校验值）：方案① `e900v22e_cm211-1_201-1_s905l3b_android9.img`（兼容已验证）、方案② `FH680LC-HB-9.img`（ATV 桌面，推荐先试）、USB Burning Tool v2.2.4、SmartTube 32.99s。
- **关键辨析**：U 盘启动再转 eMMC 只有 fnOS 可行；安卓 TV 必须 A-A 双公头线 + 拆机短接线刷；USB-TTL 线只能串口调试。

> 免责声明：刷机有风险，操作前请自行备份数据。本仓库仅为个人技术记录，不涉及任何厂商官方固件分发。
