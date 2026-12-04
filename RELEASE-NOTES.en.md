## What changed · v2.2.1

[简体中文](RELEASE-NOTES.md) · [English](RELEASE-NOTES.en.md) · [日本語](RELEASE-NOTES.ja.md) · [繁體中文](RELEASE-NOTES.zh-TW.md)

- With compatibility mode off, the optimizer opens the official launcher without arguments.
- If the official launcher cannot be found, the optimizer asks you to check the installation folder. Clicking launch while the game is running does not start a second copy.
- File Explorer and the optimizer window now show the same project icon.
- The screen translation guide now opens the current Foxo release and explains where to find the bundled glossary.

## Quick start

Works on 64-bit Windows 10 and 11. Extract the entire ZIP to a writable folder and run `Optimizer.exe`. The app starts in your Windows display language when supported. Change it in Settings.

The ZIP includes the application, the public certificate, the SHA-256 checksum manifest and its signature. [v2.2.1 executable](bin/Optimizer.exe) · [Published ZIP](https://github.com/ExpGiftia/azur-promilia-optimizer-gui/releases/latest)

## Code signing

Windows may show an untrusted publisher by default because the release uses a self-signed certificate. The tool leaves Windows trust settings as configured. Verify the certificate SHA-256 before importing it manually. [Verify the certificate](docs/SIGNING.en.md)

[Azur Promilia Optimizer GUI](README.en.md)
