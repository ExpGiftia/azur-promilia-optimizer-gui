## 本版变化 · v2.2.2

[简体中文](RELEASE-NOTES.md) · [English](RELEASE-NOTES.en.md) · [日本語](RELEASE-NOTES.ja.md) · [繁體中文](RELEASE-NOTES.zh-TW.md)

- 默认开启兼容模式，点击「优化并启动游戏」会打开官方启动器。关闭后，优化器会将 `-start=azurpromilia_launcher` 传给所选区服的游戏主程序，直接启动游戏。
- 直启时「保留启动器」开关不可用。需要更新、登录或直启失败时，请重新开启兼容模式。
- 游戏已运行时，切换模式不会重启游戏。退出游戏后，下次启动使用新设置。

## 快速开始

适用于 Windows 10 / 11 x64。下载 ZIP，完整解压到可写入的目录后打开 Optimizer.exe。首次启动按 Windows 显示语言选择界面语言，也可以在「设置」中切换。

ZIP 内含程序、公开证书、SHA-256 校验清单及其签名。 [v2.2.2 程序](bin/Optimizer.exe) · [已发布的 ZIP](https://github.com/ExpGiftia/azur-promilia-optimizer-gui/releases/latest)

## 签名说明

Windows 默认仍可能显示发行者不受信任。这是自签证书的信任限制。工具不会修改系统信任设置。若要手动导入，请先核对发布证书的 SHA-256。 [验证证书](docs/SIGNING.cn.md)

[蓝色星原优化器-GUI](README.md)
