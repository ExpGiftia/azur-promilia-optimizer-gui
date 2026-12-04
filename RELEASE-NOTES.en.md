## What changed · v2.2.2

[简体中文](RELEASE-NOTES.md) · [English](RELEASE-NOTES.en.md) · [日本語](RELEASE-NOTES.ja.md) · [繁體中文](RELEASE-NOTES.zh-TW.md)

- Compatibility mode is on by default and opens the official launcher. Turn it off to start the selected game executable directly with `-start=azurpromilia_launcher`.
- Keep launcher open is unavailable during direct launch. Turn compatibility mode back on if you need to update or sign in through the launcher, or if direct launch fails.
- Changing modes while the game is running does not restart it. The change takes effect the next time you start the game.

## Quick start

Works on 64-bit Windows 10 and 11. Extract the entire ZIP to a writable folder and run `Optimizer.exe`. The app starts in your Windows display language when supported. Change it in Settings.

The ZIP includes the application, the public certificate, the SHA-256 checksum manifest and its signature. [v2.2.2 executable](bin/Optimizer.exe) · [Published ZIP](https://github.com/ExpGiftia/azur-promilia-optimizer-gui/releases/latest)

## Code signing

Windows may show an untrusted publisher by default because the release uses a self-signed certificate. The tool leaves Windows trust settings as configured. Verify the certificate SHA-256 before importing it manually. [Verify the certificate](docs/SIGNING.en.md)

[Azur Promilia Optimizer GUI](README.en.md)
