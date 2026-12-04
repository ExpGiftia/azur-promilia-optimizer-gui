<div align="center">

# アズールプロミリア 最適化ツール GUI

Windows でゲームの起動設定を調整し、シェーダーキャッシュを管理できます。カクつきが気になるときは、CPU、メモリ、GPU の使用状況を記録して原因を調べられます。

<a href="https://github.com/ExpGiftia/azur-promilia-optimizer-gui/releases/latest">ダウンロード</a> · <a href="#使い方">使い方</a> · <a href="./RELEASE-NOTES.ja.md">リリースノート</a>

<a href="./README.md" lang="zh-CN">简体中文</a> · <a href="./README.zh-TW.md" lang="zh-TW">繁體中文</a> · <a href="./README.en.md" lang="en">English</a> · <strong>日本語</strong>

<a href="./LICENSE-PolyForm-Noncommercial-1.0.0.md">コード · PolyForm Noncommercial 1.0.0</a> &nbsp;|&nbsp; <a href="./LICENSE">ドキュメント · CC BY-SA 4.0</a>

</div>

[v2.2.2](https://github.com/ExpGiftia/azur-promilia-optimizer-gui/releases/tag/v2.2.2) · 「設定」で、公式ランチャーを使う起動方法と、ゲームを直接起動する方法を切り替えられます。 [主な変更点](RELEASE-NOTES.ja.md)


## 使い方

64 ビット版の Windows 10／11 に対応しています。ZIP ファイルをダウンロードし、すべてのファイルを書き込み可能なフォルダーに展開してから、`Optimizer.exe` を起動してください。初回起動時の表示言語は、Windows の表示言語に合わせて設定されます。言語は「設定」で切り替えられます。

ZIP ファイルには、実行ファイル、公開証明書、SHA-256 チェックサムの一覧とその署名が含まれています。 [v2.2.2 の実行ファイル](bin/Optimizer.exe) · [配布中の ZIP](https://github.com/ExpGiftia/azur-promilia-optimizer-gui/releases/latest)

クライアントのカードから、全サーバー、中国本土版のみ、海外サーバーのみを選べます。インストール先を指定することもできます。台湾版と中国本土版はキャッシュを共有する場合があるため、削除する前にプレビューで対象をご確認ください。

## ゲームの起動と画面翻訳

初期設定では互換モードが有効です。起動ボタンを押すと公式ランチャーが開きます。互換モードを無効にすると、選択したサーバーのゲームを `-start=azurpromilia_launcher` 引数付きで直接起動します。 直接起動時は「ランチャーを保持」を変更できません。更新やログインにランチャーが必要な場合や、直接起動できない場合は、互換モードを再度有効にしてください。 互換モードでは、中国本土版、台湾版、韓国版の「ランチャーを保持」を個別に設定できます。設定はツールを終了するまで保持されます。日本版ではゲームが終了するのを防ぐため、「ランチャーを保持」は常に有効です。

互換モードを無効にしようとすると、確認画面が表示されます。15 秒後に、設定を変更するかキャンセルするかを選べます。

「画面翻訳」から Foxo を起動できます。Windows x64 用ポータブル版の ZIP ファイルを展開し、`Foxo.exe` があるフォルダーを選んでください。日本語から簡体字中国語への翻訳用辞書は同梱されています。オンライン翻訳を利用すると、翻訳対象のテキストが選択したサービスに送信されます。 [Foxo のダウンロード](https://github.com/ExpGiftia/Foxo/releases/latest)

## パフォーマンスの記録と設定の復元

シェーダーキャッシュの確認・削除・移動、ログオン時の自動修復、設定の復元ができます。パフォーマンス記録は実行ごとに別の CSV に保存され、ゲームプロセスやインストール先ドライブの状況も確認できます。不具合の報告には、「実行ログ」のメニューから書き出したログ、ご利用のサーバー、再現手順を添えてください。共有前にログに含まれる個人用のパスをご確認ください。 [GitHub Issues](https://github.com/ExpGiftia/azur-promilia-optimizer-gui/issues)

## 署名について

自己署名証明書を使用しているため、Windows の既定の設定では発行元を信頼できないと表示される場合があります。ツールが Windows の信頼設定を変更することはありません。手動でインポートする場合は、あらかじめ証明書の SHA-256 ハッシュ値を照合してください。 [証明書の確認手順](docs/SIGNING.ja.md)

## ソースからビルドする

Visual Studio の「C++ によるデスクトップ開発」と Windows SDK が必要です。リポジトリのルートで以下のコマンドを実行すると、out\Optimizer.exe が生成されます。テストには模擬クライアントと一時フォルダーを使います。

```powershell
.\gui\Build.ps1
.\gui\tests\Run.ps1
```

## BAT 版とライセンス

スクリプト版 · [CN](https://github.com/ExpGiftia/azur-promilia-optimizer-cn) · [International](https://github.com/ExpGiftia/azur-promilia-optimizer)

[PolyForm Noncommercial 1.0.0](LICENSE-PolyForm-Noncommercial-1.0.0.md) · [CC BY-SA 4.0](LICENSE) · [Source Han Sans](LICENSE-Source-Han-Sans.txt) · [Foxo](LICENSE-Foxo-Icon.txt)
