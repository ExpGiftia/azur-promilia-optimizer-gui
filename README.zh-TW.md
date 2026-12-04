<div align="center">

# 藍色星原最佳化工具 GUI

在 Windows 上調整遊戲啟動設定、管理著色器快取，並記錄 CPU、記憶體與 GPU 使用量，協助排查遊戲卡頓。

<a href="https://github.com/ExpGiftia/azur-promilia-optimizer-gui/releases/latest">下載</a> · <a href="#開始使用">開始使用</a> · <a href="./RELEASE-NOTES.zh-TW.md">版本說明</a>

<a href="./README.md" lang="zh-CN">简体中文</a> · <strong>繁體中文</strong> · <a href="./README.en.md" lang="en">English</a> · <a href="./README.ja.md" lang="ja">日本語</a>

<a href="./LICENSE-PolyForm-Noncommercial-1.0.0.md">程式碼 · PolyForm Noncommercial 1.0.0</a> &nbsp;|&nbsp; <a href="./LICENSE">文件 · CC BY-SA 4.0</a>

</div>

[v2.2.3](https://github.com/ExpGiftia/azur-promilia-optimizer-gui/releases/tag/v2.2.3) · 修正了部分陸服、B 服與日服安裝環境找不到官方啟動器的問題。 [本版變更](RELEASE-NOTES.zh-TW.md)


## 開始使用

適用於 64 位元 Windows 10／11。下載 ZIP，將整個壓縮檔解壓縮到可寫入的資料夾，再開啟 Optimizer.exe。首次啟動時會依 Windows 顯示語言設定介面，也可以在「設定」中切換。

ZIP 內含程式、公開憑證、SHA-256 校驗清單及其簽章。 [v2.2.3 執行檔](bin/Optimizer.exe) · [已發布的 ZIP](https://github.com/ExpGiftia/azur-promilia-optimizer-gui/releases/latest)

按一下用戶端卡片，可選擇「所有伺服器」「僅限陸服」或「僅限國際服」，也能手動指定安裝資料夾。台服與陸服可能共用快取位置，清理前請先預覽。

## 啟動遊戲和螢幕翻譯

相容模式預設為開啟。點選「最佳化並啟動遊戲」會開啟官方啟動器。關閉相容模式後，最佳化工具會將 `-start=azurpromilia_launcher` 傳給所選伺服器的遊戲主程式，直接啟動遊戲。 直接啟動時無法操作「保留啟動器」開關。如果需要更新、登入，或無法直接啟動遊戲，請重新開啟相容模式。 相容模式下，陸服、台服與韓服可個別切換「保留啟動器」，設定會保留到這次程式關閉為止。日服固定保留啟動器，開關會維持開啟且鎖定，避免遊戲一併結束。

關閉相容模式時會顯示確認視窗。等待 15 秒後，即可確認或取消。

點選「螢幕翻譯」即可開啟 Foxo。下載並解壓縮 Windows x64 可攜版 ZIP，再選取存放 `Foxo.exe` 的資料夾。可攜版已內建日文轉簡體中文的詞庫。使用線上翻譯時，待翻譯的文字會傳送至所選的服務。 [下載 Foxo](https://github.com/ExpGiftia/Foxo/releases/latest)

## 效能監控與還原

可預覽、清理或移轉著色器快取、管理登入時的自動修復，以及在遊戲結束後還原設定。每次監控都會建立一份 CSV，可記錄遊戲處理程序及安裝磁碟機的資料。回報問題時，請從執行記錄選單匯出記錄並開啟資料夾，附上伺服器及重現步驟。分享前請確認記錄中的個人路徑。 [GitHub Issues](https://github.com/ExpGiftia/azur-promilia-optimizer-gui/issues)

## 數位簽章

由於使用自我簽署憑證，Windows 預設可能會顯示不信任發行者。工具會保留 Windows 目前的信任設定。如要手動匯入，請先核對憑證的 SHA-256。 [驗證憑證](docs/SIGNING.tw.md)

## 從原始碼建置

安裝 Visual Studio 的「使用 C++ 的桌面開發」及 Windows SDK。在存放庫根目錄中使用 PowerShell 執行下列指令，建置結果會儲存在 out\Optimizer.exe。測試會使用模擬用戶端及暫存資料夾。

```powershell
.\gui\Build.ps1
.\gui\tests\Run.ps1
```

## BAT 專案與授權

指令碼版本 · [CN](https://github.com/ExpGiftia/azur-promilia-optimizer-cn) · [International](https://github.com/ExpGiftia/azur-promilia-optimizer)

[PolyForm Noncommercial 1.0.0](LICENSE-PolyForm-Noncommercial-1.0.0.md) · [CC BY-SA 4.0](LICENSE) · [Source Han Sans](LICENSE-Source-Han-Sans.txt) · [Foxo](LICENSE-Foxo-Icon.txt)
