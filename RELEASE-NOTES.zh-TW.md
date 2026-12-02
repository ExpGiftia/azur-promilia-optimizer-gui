## 本版變更

[简体中文](RELEASE-NOTES.md) · [English](RELEASE-NOTES.en.md) · [日本語](RELEASE-NOTES.ja.md) · [繁體中文](RELEASE-NOTES.zh-TW.md)

- 同一個執行檔支援陸服、日服、台服與韓服，介面可切換簡體中文、英文、日文及繁體中文。
- GUI 預設會使用官方啟動器。相容模式會鎖定日服的「保留啟動器」，其他伺服器可個別切換。
- 關閉相容模式時，會提醒 TapTap、WeGame 等平台的玩家優先使用官方啟動器。等待 15 秒後可確認切換為直接啟動或取消。
- 可以從主畫面單獨開啟 Foxo。
- 從獨立 GUI 存放庫檢查更新及回報問題。介面使用內嵌思源黑體，GPU 繪製失敗時會切換為軟體繪製。

## 開始使用

適用於 64 位元 Windows 10／11。下載 ZIP，將整個壓縮檔解壓縮到可寫入的資料夾，再開啟 Optimizer.exe。首次啟動時會依 Windows 顯示語言設定介面，也可以在「設定」中切換。

ZIP 內含程式、公開憑證、SHA-256 校驗清單及其簽章。 [AzurPromilia-Optimizer-GUI-v2.0.0-win-x64.zip](https://github.com/ExpGiftia/azur-promilia-optimizer-gui/releases/download/v2.0.0/AzurPromilia-Optimizer-GUI-v2.0.0-win-x64.zip)

## 數位簽章

由於使用自我簽署憑證，Windows 預設可能會顯示不信任發行者。工具會保留 Windows 目前的信任設定。如要手動匯入，請先核對憑證的 SHA-256。 [驗證憑證](docs/SIGNING.tw.md)

[藍色星原最佳化工具 GUI](README.zh-TW.md)
