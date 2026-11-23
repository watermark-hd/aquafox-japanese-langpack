# Aquafox 日本語化パック

PowerPC Mac 向けブラウザ「Aquafox」の表示を日本語にする言語パックです。
Firefox 45.9.0esr の公式日本語言語パックをもとに、Aquafox 独自の項目（約80箇所）を翻訳して追加しています。

## 同梱ファイル

・Install.command … インストーラ（ダブルクリックで実行）
・langpack-ja@firefox.mozilla.org.xpi … 言語パック本体（名前の変更は不要です）
・README.rtf … このファイル
・LICENSE.txt … ライセンス（Mozilla Public License 2.0）

## インストール方法（かんたん）

1. Aquafox を完全に終了します（メニューの「Aquafox」→「Quit Aquafox」）。
2. 「Install.command」をダブルクリックします。ターミナルが開いて自動で処理されます。
3. 「完了しました」と表示されたらターミナルのウインドウを閉じ、Aquafox を起動します。

インストーラは次のことを行います。
・言語パックを ~/Library/Application Support/Aquafox/Profiles/（プロファイル名）/extensions/ にコピー
・設定 general.useragent.locale を ja に変更
・ブックマークメニューの「Recently Bookmarked」「Recent Tags」「Most Visited」を日本語で作り直すよう設定
・元の設定ファイルは prefs.js.before-ja という名前でバックアップ

## インストール方法（手動）

1. Aquafox を完全に終了します。
2. Finder の「移動」メニュー →「フォルダへ移動...」で次の場所を開きます。
   ~/Library/Application Support/Aquafox/Profiles/
3. 中のフォルダ（xxxxxxxx.default のような名前）を開き、extensions フォルダを開きます（無ければ作成）。
4. langpack-ja@firefox.mozilla.org.xpi をそのままコピーします（名前は変えないでください）。
5. Aquafox を起動し、アドレスバーに about:config と入力して開きます。
6. general.useragent.locale を ja に変更し（無ければ新規作成）、Aquafox を再起動します。

## ブックマークメニューの一部が英語のままの場合

「Recently Bookmarked」「Recent Tags」「Most Visited」は、プロファイルを初めて使ったときの言語で作られ、そのまま保存されています。手動でインストールした場合は、about:config で browser.places.smartBookmarksVersion を右クリック →「リセット」してから Aquafox を再起動すると、日本語で作り直されます。
（これらの項目を以前に削除していた場合も、元の位置に作り直されます。）

## 英語表示に戻すには

about:config で general.useragent.locale を en-US に戻して再起動します。完全に削除する場合は、extensions フォルダの langpack-ja@firefox.mozilla.org.xpi を Aquafox 終了中に削除してください。

## 対応環境

・Aquafox 45.43.1
・動作確認: iBook G4 / Mac OS X 10.4.11 (Tiger)

## ライセンス・謝辞

Mozilla Japanese L10N Community による Firefox 公式日本語言語パック（MPL 2.0）を土台にしています。追加の翻訳も同じライセンスで提供します。Aquafox / TenFourFox の開発・保守にあたられている Cameron Kaiser 氏をはじめとする開発者・コントリビューターの皆様に感謝します。

----------------------------------------

# English

Japanese language pack for Aquafox (PowerPC Mac).

Easy install: quit Aquafox, double-click "Install.command", then launch Aquafox.

Manual install: with Aquafox quit, copy langpack-ja@firefox.mozilla.org.xpi (no renaming needed) into ~/Library/Application Support/Aquafox/Profiles/<profile>/extensions/, then set general.useragent.locale to ja in about:config and restart. To get the "Recently Bookmarked" / "Recent Tags" / "Most Visited" items in Japanese, reset browser.places.smartBookmarksVersion in about:config and restart.

License: MPL 2.0 (see LICENSE.txt).
