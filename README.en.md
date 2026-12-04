<div align="center">

# Azur Promilia Optimizer GUI

Adjust launch settings, manage the shader cache, and record CPU, memory, and GPU usage to investigate stuttering on Windows.

<a href="https://github.com/ExpGiftia/azur-promilia-optimizer-gui/releases/latest">Download</a> · <a href="#quick-start">Quick start</a> · <a href="./RELEASE-NOTES.en.md">Release notes</a>

<a href="./README.md" lang="zh-CN">简体中文</a> · <a href="./README.zh-TW.md" lang="zh-TW">繁體中文</a> · <strong>English</strong> · <a href="./README.ja.md" lang="ja">日本語</a>

<a href="./LICENSE-PolyForm-Noncommercial-1.0.0.md">Code · PolyForm Noncommercial 1.0.0</a> &nbsp;|&nbsp; <a href="./LICENSE">Documentation · CC BY-SA 4.0</a>

</div>

[v2.2.3](https://github.com/ExpGiftia/azur-promilia-optimizer-gui/releases/tag/v2.2.3) · This release improves official launcher detection for the CN, Bilibili and Japanese clients. [What changed](RELEASE-NOTES.en.md)


## Quick start

Works on 64-bit Windows 10 and 11. Extract the entire ZIP to a writable folder and run `Optimizer.exe`. The app starts in your Windows display language when supported. Change it in Settings.

The ZIP includes the application, the public certificate, the SHA-256 checksum manifest and its signature. [v2.2.3 executable](bin/Optimizer.exe) · [Published ZIP](https://github.com/ExpGiftia/azur-promilia-optimizer-gui/releases/latest)

Click the client card to choose All servers, CN only, or International servers only. You can also select an installation folder. CN and TW may share cache paths. Preview the cache before clearing it.

## Launching the game and translating the screen

Compatibility mode is on by default and opens the official launcher. Turn it off to start the selected game executable directly with `-start=azurpromilia_launcher`. Keep launcher open is unavailable during direct launch. Turn compatibility mode back on if you need to update or sign in through the launcher, or if direct launch fails. In compatibility mode, CN, TW, and KR each have a Keep launcher open setting for the current session. The switch is locked on for JP to prevent the game from closing with the launcher.

When turning off compatibility mode, wait 15 seconds in the confirmation dialog, then confirm or cancel.

Use **Translate screen** to open Foxo. Extract its Windows x64 portable ZIP and select the folder containing `Foxo.exe`. The portable package includes the Japanese–Simplified Chinese glossary. Online translation sends the text to the selected provider. [Download Foxo](https://github.com/ExpGiftia/Foxo/releases/latest)

## Monitoring and restoring settings

Preview, clean, or move shader caches, manage logon repair tasks, and restore settings after playing. Each monitoring run writes a separate CSV and can sample the game process and installation drive. Open the activity log menu to export the log and open its folder. Include your server and reproduction steps when reporting a problem, and review the log for personal paths before sharing. [GitHub Issues](https://github.com/ExpGiftia/azur-promilia-optimizer-gui/issues)

## Code signing

Windows may show an untrusted publisher by default because the release uses a self-signed certificate. The tool leaves Windows trust settings as configured. Verify the certificate SHA-256 before importing it manually. [Verify the certificate](docs/SIGNING.en.md)

## Build from source

Install the Visual Studio Desktop development with C++ workload and the Windows SDK. Run the commands below from the repository root in PowerShell. The build writes out\Optimizer.exe. The tests use simulated clients and temporary directories.

```powershell
.\gui\Build.ps1
.\gui\tests\Run.ps1
```

## BAT projects and licenses

Script editions · [CN](https://github.com/ExpGiftia/azur-promilia-optimizer-cn) · [International](https://github.com/ExpGiftia/azur-promilia-optimizer)

[PolyForm Noncommercial 1.0.0](LICENSE-PolyForm-Noncommercial-1.0.0.md) · [CC BY-SA 4.0](LICENSE) · [Source Han Sans](LICENSE-Source-Han-Sans.txt) · [Foxo](LICENSE-Foxo-Icon.txt)
