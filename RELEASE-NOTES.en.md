## What changed

[简体中文](RELEASE-NOTES.md) · [English](RELEASE-NOTES.en.md) · [日本語](RELEASE-NOTES.ja.md) · [繁體中文](RELEASE-NOTES.zh-TW.md)

- One executable handles CN, JP, TW, and KR, with Simplified Chinese, English, Japanese, and Traditional Chinese interfaces.
- The GUI uses the official launcher by default. JP always keeps its launcher open in compatibility mode. Other supported servers each have their own toggle.
- Turning off compatibility mode shows a warning for players who launch through platforms such as TapTap or WeGame. After 15 seconds, you can confirm direct launch or cancel.
- Open Foxo from the dashboard.
- The GUI checks for updates and reports issues in this repository. It uses embedded Source Han Sans and falls back to software rendering if GPU rendering fails.

## Quick start

Works on 64-bit Windows 10 and 11. Extract the entire ZIP to a writable folder and run `Optimizer.exe`. The app starts in your Windows display language when supported. Change it in Settings.

The ZIP includes the application, the public certificate, the SHA-256 checksum manifest and its signature. [AzurPromilia-Optimizer-GUI-v2.0.0-win-x64.zip](https://github.com/ExpGiftia/azur-promilia-optimizer-gui/releases/download/v2.0.0/AzurPromilia-Optimizer-GUI-v2.0.0-win-x64.zip)

## Code signing

Windows may show an untrusted publisher by default because the release uses a self-signed certificate. The tool leaves Windows trust settings as configured. Verify the certificate SHA-256 before importing it manually. [Verify the certificate](docs/SIGNING.en.md)

[Azur Promilia Optimizer GUI](README.en.md)
