# 蓝色星原优化器-GUI

适用于 Windows 10 / 11 x64。下载 `Optimizer.exe` 到有写入权限的文件夹并双击运行，也可以下载 ZIP 或 7z 后解压使用。首次启动会根据 Windows 显示语言选择简体中文、繁體中文、日本語或 English，可在「设置」中切换。[下载 Optimizer.exe](https://github.com/ExpGiftia/azur-promilia-optimizer-gui/releases/latest/download/Optimizer.exe) · [v1.0.0 正式版与压缩包](https://github.com/ExpGiftia/azur-promilia-optimizer-gui/releases/tag/v1.0.0)

点击客户端卡片可在「全服」「仅国服」「仅国际服」之间切换。支持国服、日服、台服和韩服。日服启动游戏后保留官方启动器。台服与国服可能共用缓存路径，清理前可先查看预览。

GUI 提供缓存预览、清理和迁移、登录时修复缓存联接、性能优化与还原，以及性能和缓存写入的 CSV 记录。「运行日志」右上角可展开日志导出和打开目录的按钮。[反馈问题](https://github.com/ExpGiftia/azur-promilia-optimizer-gui/issues)

**Windows 默认不会信任本项目的自签名发行者。** 工具不会修改系统证书信任设置。可以在文件属性的「数字签名」中查看签名，并与仓库中的公开证书核对。[公开证书](AzurPromilia-CodeSigning.cer)

从源码构建需要 Visual Studio 的「使用 C++ 的桌面开发」工作负载和 Windows SDK。在仓库根目录运行 `.\gui\Build.ps1`，生成文件位于 `out\Optimizer.exe`。运行 `.\gui\tests\Run.ps1` 可使用临时目录和模拟客户端执行回归测试。

两份原始 GUI 分支按提取时的提交保存在本仓库。[国服源码](https://github.com/ExpGiftia/azur-promilia-optimizer-gui/tree/source/mainland) · [国际服源码](https://github.com/ExpGiftia/azur-promilia-optimizer-gui/tree/source/international)

代码沿用 PolyForm Noncommercial 1.0.0，文档沿用 CC BY-SA 4.0。[代码许可](LICENSE-PolyForm-Noncommercial-1.0.0.md) · [文档许可](LICENSE)
