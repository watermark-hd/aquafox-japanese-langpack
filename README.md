# Aquafox 日本語言語パック / Japanese Language Pack for Aquafox

[Aquafox](https://sourceforge.net/projects/aquafox/)（[TenFourFox](https://www.tenfourfox.com/) のフォークで、PowerPC Mac 向けに開発が続けられている Firefox 系ブラウザ）用の日本語ロケールです。

公式には de / es-ES / en-US / fi / fr / it / pl / ru / sv-SE の9言語のみが提供されており、日本語ロケールは存在しませんでした。本パックはその空白を埋めるものです。

A Japanese (`ja`) locale for **Aquafox**, a fork of TenFourFox that keeps a Firefox-based browser alive on PowerPC Macs. Aquafox currently ships with de / es-ES / en-US / fi / fr / it / pl / ru / sv-SE only — no Japanese. This fills that gap.

---

## 対応バージョン / Compatibility

- 対象アプリ ID: `{ec8030f7-c20a-464f-9b0e-13a3a9e97384}`（Firefox/Gecko）
- 対応バージョン範囲: `45.9.0` 〜 `45.*`（Aquafox 45.43.1 を含む）
- 動作確認環境: iBook G4 (PowerBook6,5) / Mac OS X 10.4.11 / Aquafox 45.43.1

これは Mozilla 公式の Firefox 45.9.0esr 用 `ja` langpack の `install.rdf` をそのまま使っており、`maxVersion=45.*` が Aquafox のバージョンをカバーするため、targetApplication の書き換えは不要でした。

Tested on iBook G4 (PowerBook6,5), Mac OS X 10.4.11, Aquafox 45.43.1. Uses Mozilla's official Firefox 45.9.0esr `ja` langpack `install.rdf` as-is — no `targetApplication` rewrite was needed since `maxVersion=45.*` already covers Aquafox.

## インストール方法 / Installation

1. `aquafox-ja-langpack.xpi` をダウンロードします。
2. Aquafox を起動し、メニューから `ツール > アドオン`（英語UIの場合 `Tools > Add-ons`）を開きます。
3. 歯車アイコンから「ファイルからアドオンをインストール」を選び、ダウンロードした `.xpi` を選択します。
4. インストール後、アドレスバーに `about:config` と入力して開きます（警告が出たら「危険性を承知の上で使用する」を選択）。
5. `general.useragent.locale` を検索し、値を `ja` に書き換えます（初期値は `en-US`）。
6. Aquafox を再起動すると、UI が日本語化されます。

1. Download `aquafox-ja-langpack.xpi`.
2. Open `Tools > Add-ons` in Aquafox.
3. Use the gear icon → "Install Add-on From File" and select the downloaded `.xpi`.
4. Go to `about:config`, accept the warning if prompted.
5. Search for `general.useragent.locale` and set its value to `ja` (default is `en-US`).
6. Restart Aquafox. The UI will now be in Japanese.

## 何をしたか / What this is

TenFourFox 系フォークは独自の UI 文字列（環境設定パネル、メディア再生速度メニューなど）を追加しています。公式 Firefox 45.9.0esr の `ja` langpack をそのまま入れると、この差分エントリが欠落して XUL エラーが発生します。

1. Mozilla 公式 `ja` langpack (Firefox 45.9.0esr) を土台にする
2. Aquafox の `omni.ja` から `en-US` ロケールを抽出し、Firefox 45 の `en-US` と diff を取る
3. 差分（Aquafox/TenFourFox 独自追加分、約80エントリ・8ファイル）だけを翻訳
4. 公式 langpack にマージして、完全なロケールパックとして再パッケージ

差分の全リストと翻訳内容は [`TRANSLATED_STRINGS.md`](./TRANSLATED_STRINGS.md) を参照してください。

TenFourFox-based forks add their own UI strings (preferences panels, media playback rate menu, etc.) that don't exist in stock Firefox. Installing the official `ja` langpack as-is causes XUL errors on those missing entities. This pack:

1. Starts from Mozilla's official `ja` langpack for Firefox 45.9.0esr
2. Diffs Aquafox's `en-US` locale (extracted from `omni.ja`) against stock Firefox 45's `en-US` to find what's Aquafox/TenFourFox-specific
3. Translates just that diff (~80 entries across 8 files)
4. Merges it into the official langpack to produce one self-contained `ja` locale

See [`TRANSLATED_STRINGS.md`](./TRANSLATED_STRINGS.md) for the full list of diffed/translated entries.

## クレジット / Credits

- ベースとなった `ja` langpack: Mozilla Japanese L10N Community
- Aquafox / TenFourFox: Cameron Kaiser and contributors（`about:` ダイアログのクレジット参照）

## ライセンス / License

各ロケールファイルは Mozilla 由来のヘッダーの通り [Mozilla Public License 2.0](./LICENSE) の下で提供されています。翻訳・マージされた追加分も同ライセンスに従います。

Locale files retain their original Mozilla MPL 2.0 headers. The translated/merged additions are provided under the same license — see [`LICENSE`](./LICENSE).

## 既知の制限 / Known limitations

- 全 UI 文字列を実機で網羅的に確認したわけではありません。表示崩れや未翻訳箇所を見つけた場合は Issue でお知らせください。
- Not every UI string has been exhaustively verified on real hardware. If you spot a rendering glitch or an untranslated string, please open an issue.
