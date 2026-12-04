## 本版变化 · v2.2.3

[简体中文](RELEASE-NOTES.md) · [English](RELEASE-NOTES.en.md) · [日本語](RELEASE-NOTES.ja.md) · [繁體中文](RELEASE-NOTES.zh-TW.md)

- 国服和 B 服的游戏与启动器分开存放时，优化器会识别同一安装下版本号较新的启动器。
- 日服游戏和启动器分开安装在同一父目录时，现在可以找到配套的启动器。Windows 安装记录中路径为空时，也会通过已登记的启动器位置查找游戏。
- 官方启动器要求管理员权限时，Windows 会显示权限确认窗口。取消后会回到优化器。仅有日服游戏本体时，直启模式也能识别这份安装。

## 快速开始

适用于 Windows 10 / 11 x64。下载 ZIP，完整解压到可写入的目录后打开 Optimizer.exe。首次启动按 Windows 显示语言选择界面语言，也可以在「设置」中切换。

ZIP 内含程序、公开证书、SHA-256 校验清单及其签名。 [v2.2.3 程序](bin/Optimizer.exe) · [已发布的 ZIP](https://github.com/ExpGiftia/azur-promilia-optimizer-gui/releases/latest)

## 签名说明

Windows 默认仍可能显示发行者不受信任。这是自签证书的信任限制。工具不会修改系统信任设置。若要手动导入，请先核对发布证书的 SHA-256。 [验证证书](docs/SIGNING.cn.md)

[蓝色星原优化器-GUI](README.md)
