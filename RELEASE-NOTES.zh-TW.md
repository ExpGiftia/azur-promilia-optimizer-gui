## 本版變更 · v2.2.1

[简体中文](RELEASE-NOTES.md) · [English](RELEASE-NOTES.en.md) · [日本語](RELEASE-NOTES.ja.md) · [繁體中文](RELEASE-NOTES.zh-TW.md)

- 關閉相容模式時，最佳化工具會開啟官方啟動器，不會附加啟動參數。
- 找不到官方啟動器時，會提示你確認安裝資料夾。遊戲執行中再次點選啟動，也不會重複開啟遊戲。
- Windows 檔案總管和最佳化工具主視窗現在會顯示相同的專案圖示。
- 修正「螢幕翻譯」安裝說明的下載連結，並更新可攜版內建詞庫的說明。

## 開始使用

適用於 64 位元 Windows 10／11。下載 ZIP，將整個壓縮檔解壓縮到可寫入的資料夾，再開啟 Optimizer.exe。首次啟動時會依 Windows 顯示語言設定介面，也可以在「設定」中切換。

ZIP 內含程式、公開憑證、SHA-256 校驗清單及其簽章。 [v2.2.1 執行檔](bin/Optimizer.exe) · [已發布的 ZIP](https://github.com/ExpGiftia/azur-promilia-optimizer-gui/releases/latest)

## 數位簽章

由於使用自我簽署憑證，Windows 預設可能會顯示不信任發行者。工具會保留 Windows 目前的信任設定。如要手動匯入，請先核對憑證的 SHA-256。 [驗證憑證](docs/SIGNING.tw.md)

[藍色星原最佳化工具 GUI](README.zh-TW.md)
