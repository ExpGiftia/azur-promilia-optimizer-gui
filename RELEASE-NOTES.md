## 本版变化 · v2.2.1

[简体中文](RELEASE-NOTES.md) · [English](RELEASE-NOTES.en.md) · [日本語](RELEASE-NOTES.ja.md) · [繁體中文](RELEASE-NOTES.zh-TW.md)

- 关闭兼容模式时，优化器会不带参数打开官方启动器。
- 找不到官方启动器时会提示检查安装目录。游戏已在运行时，再次点击启动不会打开第二个游戏进程。
- Windows 资源管理器和优化器主窗口现在显示同一个项目图标。
- 修复了「屏幕翻译」安装向导中的旧下载链接，并更新了便携版词库的说明。

## 快速开始

适用于 Windows 10 / 11 x64。下载 ZIP，完整解压到可写入的目录后打开 Optimizer.exe。首次启动按 Windows 显示语言选择界面语言，也可以在「设置」中切换。

ZIP 内含程序、公开证书、SHA-256 校验清单及其签名。 [v2.2.1 程序](bin/Optimizer.exe) · [已发布的 ZIP](https://github.com/ExpGiftia/azur-promilia-optimizer-gui/releases/latest)

## 签名说明

Windows 默认仍可能显示发行者不受信任。这是自签证书的信任限制。工具不会修改系统信任设置。若要手动导入，请先核对发布证书的 SHA-256。 [验证证书](docs/SIGNING.cn.md)

[蓝色星原优化器-GUI](README.md)
