## 本版變更 · v2.2.3

[简体中文](RELEASE-NOTES.md) · [English](RELEASE-NOTES.en.md) · [日本語](RELEASE-NOTES.ja.md) · [繁體中文](RELEASE-NOTES.zh-TW.md)

- 陸服或 B 服的遊戲與啟動器分開存放時，工具會尋找同一份安裝中版本較新的啟動器。
- 日服遊戲和啟動器分別安裝在同一層的兩個資料夾時，現在可以找到對應的啟動器。若 Windows 未記錄安裝路徑，也會透過已登錄的啟動器位置尋找遊戲。
- 官方啟動器需要系統管理員權限時，Windows 會顯示確認視窗。取消後會回到最佳化工具。若只安裝了日服遊戲本體，也能在直接啟動模式下偵測到遊戲。

## 開始使用

適用於 64 位元 Windows 10／11。下載 ZIP，將整個壓縮檔解壓縮到可寫入的資料夾，再開啟 Optimizer.exe。首次啟動時會依 Windows 顯示語言設定介面，也可以在「設定」中切換。

ZIP 內含程式、公開憑證、SHA-256 校驗清單及其簽章。 [v2.2.3 執行檔](bin/Optimizer.exe) · [已發布的 ZIP](https://github.com/ExpGiftia/azur-promilia-optimizer-gui/releases/latest)

## 數位簽章

由於使用自我簽署憑證，Windows 預設可能會顯示不信任發行者。工具會保留 Windows 目前的信任設定。如要手動匯入，請先核對憑證的 SHA-256。 [驗證憑證](docs/SIGNING.tw.md)

[藍色星原最佳化工具 GUI](README.zh-TW.md)
