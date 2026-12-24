# 英雄无敌 IV · 疾风战场 | Windows 中文启动器

[**下载 Heroes4-CN.exe**](https://github.com/zdfb/Heros4/releases/download/v1.0.0/Heroes4-CN.exe) · [版本与 SHA-256 校验](https://github.com/zdfb/Heros4/releases/tag/v1.0.0)

Windows x64 单文件版，约 1.11 GiB。包含原版游戏程序、中文资源、音乐、过场动画和 106 张地图。启动时为游戏单独设置高 DPI 兼容模式，解决部分电脑上画面超出屏幕的问题。

## 如何启动

1. 在 Windows 10 或 11 x64 上下载 **Heroes4-CN.exe**。GitHub 的 Code → Download ZIP 只有启动器源码。
2. 系统盘预留至少 2 GB，双击 EXE。首次运行会解压到当前用户目录，请等待主菜单出现。以后双击同一文件即可离线启动。
3. 在主菜单点击「新游戏」，选择战役或地图。

需要 .NET Framework 4.8。程序未签名，可在下载目录用 PowerShell 执行 `Get-FileHash .\Heroes4-CN.exe`，与发行页的 SHA256SUMS.txt 比对。

## 画面与存档

在 2560 × 1440 显示器上实测进入中文主菜单，游戏显示模式为 1024 × 768。此版本使用原版四代引擎，不提供原生 2K 重制或 VCMI 功能。可按 F4 尝试切换窗口和全屏。

在资源管理器地址栏输入 `%LOCALAPPDATA%\Heroes4-CN\1.0` 打开游戏目录。存档位于其中的 **games** 文件夹。发行包没有附带个人存档。

- 已有存档请先备份，再复制到 games，避免覆盖同名文件。
- 文件损坏时，关闭游戏并将 1.0 文件夹改名，再双击 EXE 重新解压。每次启动都会复用已有的 1.0 目录。
- 卸载前先备份 games，再删除下载的 EXE 和对应解压目录。

## 从源码构建

在 Windows x64 上准备 .NET Framework 4.8 和 PowerShell。将路径换成本地有权使用的中文《疾风战场》目录，在仓库根目录执行以下命令。

```powershell
.\build.ps1 -GameDir 'D:\Games\Heroes4'
```

构建脚本按清单读取根目录主程序、DLL、图标、Data 文件和 maps 下的所有 h4c 地图。完整清单见 [build.ps1](build.ps1)。脚本在 dist 中生成中间 ZIP 和 Heroes4-CN.exe。分发时只需要 EXE。测试新构建前请备份并改名已有解压目录。

## 许可范围

[MIT 许可](LICENSE) 仅覆盖本项目的启动器和构建脚本。游戏程序、数据、地图、音乐、图标及第三方组件归各自权利人所有。发布者确认本次发行已获授权，后续分发请自行确认许可范围。本项目为非官方封装。
