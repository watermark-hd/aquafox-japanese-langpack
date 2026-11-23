#!/bin/sh
# Aquafox 日本語化パック インストーラ
# Mac OS X 10.4 Tiger (PowerPC) の /bin/sh (bash 2.05b) でも動くよう、
# sed -i や bash3 以降の機能は使わない。

XPI_ID="langpack-ja@firefox.mozilla.org"
PROFROOT="$HOME/Library/Application Support/Aquafox/Profiles"

# このスクリプトが置かれている場所（dmg の中）へ移動する
cd "`dirname "$0"`" || exit 1
SRC="`pwd`/$XPI_ID.xpi"

echo "=============================================="
echo " Aquafox 日本語化パック インストーラ"
echo " Aquafox Japanese Language Pack Installer"
echo "=============================================="
echo ""

if [ ! -f "$SRC" ]; then
    echo "エラー: $XPI_ID.xpi が見つかりません。"
    echo "Error: $XPI_ID.xpi not found next to this script."
    exit 1
fi

# Aquafox が起動中だと拡張機能の配置や prefs.js の書き換えが反映されない
# （終了時に prefs.js が上書きされる）ため、起動中なら中止する。
# [a] は grep 自身の行にマッチさせないための書き方。
if ps -axww -o command | grep -i -E '[a]quafox[^/]*\.app/Contents/MacOS/' >/dev/null 2>&1; then
    echo "Aquafox が起動しています。Aquafox を完全に終了してから、"
    echo "もう一度このファイルをダブルクリックしてください。"
    echo ""
    echo "Aquafox is running. Please quit Aquafox completely and run this again."
    exit 1
fi

if [ ! -d "$PROFROOT" ]; then
    echo "エラー: Aquafox のプロファイルフォルダが見つかりません。"
    echo "  $PROFROOT"
    echo "Aquafox を一度起動して終了してから、もう一度実行してください。"
    echo ""
    echo "Error: Aquafox profile folder not found."
    echo "Launch and quit Aquafox once, then run this again."
    exit 1
fi

COUNT=0
for PROF in "$PROFROOT"/*; do
    [ -d "$PROF" ] || continue
    NAME="`basename "$PROF"`"
    echo "プロファイル / Profile: $NAME"

    # 1. 言語パックを正しいファイル名で extensions フォルダへコピー
    mkdir -p "$PROF/extensions" || exit 1
    if cp -f "$SRC" "$PROF/extensions/$XPI_ID.xpi"; then
        echo "  - 言語パックをコピーしました / Language pack copied"
    else
        echo "  - エラー: コピーに失敗しました / Error: copy failed"
        exit 1
    fi

    # 2. prefs.js を書き換え
    #    - general.useragent.locale を ja に
    #    - browser.places.smartBookmarksVersion を削除
    #      （「最近ブックマークしたページ」「最近付けたタグ」「よく見るページ」は
    #       初回起動時の言語で作られたまま残るため、次回起動時に日本語で作り直させる）
    PREFS="$PROF/prefs.js"
    if [ -f "$PREFS" ]; then
        # 最初の1回だけバックアップを取る
        [ -f "$PREFS.before-ja" ] || cp -p "$PREFS" "$PREFS.before-ja"
        grep -v -E '"(general\.useragent\.locale|browser\.places\.smartBookmarksVersion)"' "$PREFS" > "$PREFS.tmp-ja"
        mv -f "$PREFS.tmp-ja" "$PREFS"
    fi
    echo 'user_pref("general.useragent.locale", "ja");' >> "$PREFS"
    echo "  - 表示言語を日本語に設定しました / UI locale set to ja"
    echo ""
    COUNT=`expr $COUNT + 1`
done

if [ "$COUNT" -eq 0 ]; then
    echo "エラー: プロファイルが見つかりません。"
    echo "Aquafox を一度起動して終了してから、もう一度実行してください。"
    echo ""
    echo "Error: no profile found. Launch and quit Aquafox once, then run this again."
    exit 1
fi

echo "完了しました。Aquafox を起動すると日本語で表示されます。"
echo "このウインドウは閉じてかまいません。"
echo ""
echo "Done. Launch Aquafox and the UI will be in Japanese."
echo "You can close this window."
exit 0
