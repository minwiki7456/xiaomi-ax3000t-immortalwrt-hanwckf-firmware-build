# xiaomi-ax3000t-immortalwrt-hanwckf-firmware-build

本项目通过 GitHub Actions 为 **小米 AX3000T V1（联发科 MT7981 + MT7531AE）** 自动构建闭源无线驱动 ImmortalWrt 固件及多布局不死 U-Boot。

## 支持的两套闭源驱动源码

在 **Actions → Build ImmortalWrt Firmware → Run workflow** 中可按需选择 `source`：

| 选项 | 上游源码仓库与分支 | 特点 |
| :--- | :--- | :--- |
| **`padavanonly-24.10`**（默认） | `padavanonly/immortalwrt-mt798x-6.6` (`openwrt-24.10-6.6`) | OpenWrt 24.10 + Linux 6.6 内核，保留 MTK 闭源驱动与硬件加速，较新且兼容性好 |
| **`hanwckf-21.02`** | `hanwckf/immortalwrt-mt798x` (`openwrt-21.02`) | OpenWrt 21.02 + Linux 5.4 内核，H大原版，极致轻量稳定养老 |
| **`both`** | 同时并行构建以上两套固件 | 一次触发同时产出两套 Release |

## 默认配置说明

- **目标设备**：小米 AX3000T V1（自动基于上游最新 `defconfig/mt7981-ax3000.config` 动态生成，仅保留 V1 机型，避免误刷 AN8855）
- **默认后台地址**：`http://192.168.6.1`（用户名 `root`，默认密码 `123456`）
- **DHCP 地址池**：OpenWrt 标准范围（`.100 ~ .249`）
- **预装精简插件**（见 `extra.config`）：
  - `luci-theme-argon`（Argon 主题）
  - `luci-app-upnp`（UPnP）
  - `luci-app-turboacc-mtk`（MTK 硬件加速）
  - `luci-app-eqos-mtk`（MTK 限速）
  - `luci-app-ttyd`（TTYD 网页终端）
  - `luci-app-autoreboot`（定时重启）
  - `luci-app-sqm` + `kmod-sched-cake`（SQM 智能队列，CAKE 防缓冲膨胀）
  - `zram-swap`（压缩内存）
  - 自动精简 AX3000T 无 USB 接口用不到的 ATA/SCSI/VFAT 存储驱动

## 自动变更监控与定时编译

- **每月 1 日自动检查**（北京时间 `09:05` 检查 U-Boot，`09:15` 并行检查 `24.10` 和 `21.02` 两套固件）。
- 每次运行前会自动比对上游最新 Commit 与仓库最近一次 Release：
  - **无代码变更**：约 10 秒自动跳过，不浪费编译时间；
  - **有代码变更**：自动完整编译并发布新 Release。
- 手动触发时如需忽略检查（例如修改了 `extra.config` 新增插件），勾选 **`force_build`** 即可强制重编。

## U-Boot 构建说明

在 **Actions → Build U-Boot → Run workflow** 触发，默认构建 V1 专用的多布局不死 U-Boot：
- `mt7981_ax3000t-fip-fixed-parts-multi-layout.bin`（刷入命令：`mtd write /tmp/mt7981_ax3000t-fip-fixed-parts-multi-layout.bin FIP`）
- 刷入本仓库产出的 `*-xiaomi_mi-router-ax3000t-squashfs-sysupgrade.bin` 时，在 U-Boot 界面选择 **`immortalwrt-112m`** 布局。

## License

Apache 2.0 License. See [LICENSE](LICENSE).
