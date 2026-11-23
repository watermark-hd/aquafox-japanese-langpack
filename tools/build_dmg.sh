#!/bin/sh
# 配布用 dmg を作成する（Tiger でマウントできるよう HFS+ / Apple パーティションマップ / UDZO 形式）
#
# 使い方: tools/build_dmg.sh [バージョン]
#   例) tools/build_dmg.sh 1.1   → dist/Aquafox-ja-1.1.dmg
set -eu

cd "$(dirname "$0")/.."
VERSION="${1:-$(date +%Y%m%d)}"
VOLNAME="Aquafox-ja"
OUT="dist/Aquafox-ja-$VERSION.dmg"
STAGE="dist/stage"

# 前回のステージングを片付ける（dist/stage のみ）
if [ -d "$STAGE" ]; then rm -r "$STAGE"; fi
mkdir -p "$STAGE"

# 言語パックは最初から extensions フォルダに置ける正式名で同梱する
cp aquafox-ja-langpack.xpi "$STAGE/langpack-ja@firefox.mozilla.org.xpi"
cp installer/install.command "$STAGE/Install.command"
chmod 755 "$STAGE/Install.command"
python3 tools/txt2rtf.py installer/README.txt "$STAGE/README.rtf"
cp LICENSE "$STAGE/LICENSE.txt"

rm -f "$OUT"
hdiutil create -quiet -srcfolder "$STAGE" -volname "$VOLNAME" \
    -fs HFS+ -layout SPUD -format UDZO -imagekey zlib-level=9 "$OUT"
rm -r "$STAGE"

echo "作成しました: $OUT"
