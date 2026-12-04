## What changed · v2.2.3

[简体中文](RELEASE-NOTES.md) · [English](RELEASE-NOTES.en.md) · [日本語](RELEASE-NOTES.ja.md) · [繁體中文](RELEASE-NOTES.zh-TW.md)

- For the CN and Bilibili clients, the optimizer can locate the newest numbered launcher when it is installed separately from the game.
- The optimizer can locate the Japanese launcher when it is installed beside the game or when the installer left the installation path blank in Windows.
- If the official launcher requires administrator approval, Windows now shows the permission prompt. Cancelling returns you to the optimizer. Direct launch can still detect a Japanese installation that contains only the game.

## Quick start

Works on 64-bit Windows 10 and 11. Extract the entire ZIP to a writable folder and run `Optimizer.exe`. The app starts in your Windows display language when supported. Change it in Settings.

The ZIP includes the application, the public certificate, the SHA-256 checksum manifest and its signature. [v2.2.3 executable](bin/Optimizer.exe) · [Published ZIP](https://github.com/ExpGiftia/azur-promilia-optimizer-gui/releases/latest)

## Code signing

Windows may show an untrusted publisher by default because the release uses a self-signed certificate. The tool leaves Windows trust settings as configured. Verify the certificate SHA-256 before importing it manually. [Verify the certificate](docs/SIGNING.en.md)

[Azur Promilia Optimizer GUI](README.en.md)
