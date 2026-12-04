<div align="center">

# 蓝色星原优化器-GUI

在 Windows 上调整游戏启动设置、管理着色器缓存，并记录 CPU、内存和显卡占用，排查游戏卡顿。

<a href="https://github.com/ExpGiftia/azur-promilia-optimizer-gui/releases/latest">下载</a> · <a href="#快速开始">快速开始</a> · <a href="./RELEASE-NOTES.md">更新说明</a>

<strong>简体中文</strong> · <a href="./README.zh-TW.md" lang="zh-TW">繁體中文</a> · <a href="./README.en.md" lang="en">English</a> · <a href="./README.ja.md" lang="ja">日本語</a>

<a href="./LICENSE-PolyForm-Noncommercial-1.0.0.md">代码 · PolyForm Noncommercial 1.0.0</a> &nbsp;|&nbsp; <a href="./LICENSE">文档 · CC BY-SA 4.0</a>

</div>

[v2.2.3](https://github.com/ExpGiftia/azur-promilia-optimizer-gui/releases/tag/v2.2.3) · 修复了国服、B 服和日服部分安装目录下找不到官方启动器的问题。 [本版变化](RELEASE-NOTES.md)


## 快速开始

适用于 Windows 10 / 11 x64。下载 ZIP，完整解压到可写入的目录后打开 Optimizer.exe。首次启动按 Windows 显示语言选择界面语言，也可以在「设置」中切换。

ZIP 内含程序、公开证书、SHA-256 校验清单及其签名。 [v2.2.3 程序](bin/Optimizer.exe) · [已发布的 ZIP](https://github.com/ExpGiftia/azur-promilia-optimizer-gui/releases/latest)

点击客户端卡片，可选「全服」「仅国服」或「仅国际服」，也可手动指定安装目录。台服与国服可能共用缓存目录，清理前请先查看预览。

## 游戏启动与屏幕翻译

默认开启兼容模式，点击「优化并启动游戏」会打开官方启动器。关闭后，优化器会将 `-start=azurpromilia_launcher` 传给所选区服的游戏主程序，直接启动游戏。 直启时「保留启动器」开关不可用。需要更新、登录或直启失败时，请重新开启兼容模式。 兼容模式下，国服、台服和韩服可分别切换「保留启动器」，本次运行期间会记住各区服的选择。日服固定保留启动器，开关显示为开启且锁定，避免游戏随启动器退出。

关闭兼容模式时会显示确认提示。等待 15 秒后可以确认或取消。

点击「屏幕翻译」可单独打开 Foxo。下载并解压 Windows x64 便携版 ZIP，然后选择包含 `Foxo.exe` 的目录。便携版已包含日中词库。使用联网翻译时，待翻译的文字会发送给所选服务。 [下载 Foxo](https://github.com/ExpGiftia/Foxo/releases/latest)

## 性能监控与恢复

可预览、清理或迁移着色器缓存，管理登录自愈任务，并在游玩后还原设置。性能监控会为每次采样创建单独的 CSV，可记录游戏进程和安装盘的指标。回报问题时，可从「运行日志」右上角导出日志并打开文件夹，附上区服和复现步骤。分享前请检查个人路径。 [GitHub Issues](https://github.com/ExpGiftia/azur-promilia-optimizer-gui/issues)

## 签名说明

Windows 默认仍可能显示发行者不受信任。这是自签证书的信任限制。工具不会修改系统信任设置。若要手动导入，请先核对发布证书的 SHA-256。 [验证证书](docs/SIGNING.cn.md)

## 从源码构建

安装 Visual Studio 的「使用 C++ 的桌面开发」工作负载及 Windows SDK。在仓库根目录用 PowerShell 执行下面的命令，构建生成 out\Optimizer.exe。测试使用模拟客户端和临时目录。

```powershell
.\gui\Build.ps1
.\gui\tests\Run.ps1
```

## BAT 项目与许可

脚本版下载 · [CN](https://github.com/ExpGiftia/azur-promilia-optimizer-cn) · [International](https://github.com/ExpGiftia/azur-promilia-optimizer)

[PolyForm Noncommercial 1.0.0](LICENSE-PolyForm-Noncommercial-1.0.0.md) · [CC BY-SA 4.0](LICENSE) · [Source Han Sans](LICENSE-Source-Han-Sans.txt) · [Foxo](LICENSE-Foxo-Icon.txt)
