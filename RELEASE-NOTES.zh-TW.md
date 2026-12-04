## 本版變更 · v2.2.2

[简体中文](RELEASE-NOTES.md) · [English](RELEASE-NOTES.en.md) · [日本語](RELEASE-NOTES.ja.md) · [繁體中文](RELEASE-NOTES.zh-TW.md)

- 相容模式預設為開啟。點選「最佳化並啟動遊戲」會開啟官方啟動器。關閉相容模式後，最佳化工具會將 `-start=azurpromilia_launcher` 傳給所選伺服器的遊戲主程式，直接啟動遊戲。
- 直接啟動時無法操作「保留啟動器」開關。如果需要更新、登入，或無法直接啟動遊戲，請重新開啟相容模式。
- 切換模式不會重新啟動執行中的遊戲。結束遊戲後，下次啟動就會套用新設定。

## 開始使用

適用於 64 位元 Windows 10／11。下載 ZIP，將整個壓縮檔解壓縮到可寫入的資料夾，再開啟 Optimizer.exe。首次啟動時會依 Windows 顯示語言設定介面，也可以在「設定」中切換。

ZIP 內含程式、公開憑證、SHA-256 校驗清單及其簽章。 [v2.2.2 執行檔](bin/Optimizer.exe) · [已發布的 ZIP](https://github.com/ExpGiftia/azur-promilia-optimizer-gui/releases/latest)

## 數位簽章

由於使用自我簽署憑證，Windows 預設可能會顯示不信任發行者。工具會保留 Windows 目前的信任設定。如要手動匯入，請先核對憑證的 SHA-256。 [驗證憑證](docs/SIGNING.tw.md)

[藍色星原最佳化工具 GUI](README.zh-TW.md)
