#!/usr/bin/env python3
"""UTF-8 のテキストを、Mac OS X 10.4 Tiger のテキストエディットで文字化けせずに開ける RTF に変換する。

- 出力は純粋な ASCII のみ。日本語は RTF 標準の \\uN エスケープ（符号付き16bit）で書く。
  そのためファイルのエンコーディング判定に依存せず、どの環境でも同じように表示される。
- "# " で始まる行は大見出し、"## " で始まる行は小見出し（太字）にする。
- フォントは Tiger 標準のヒラギノ角ゴ Pro W3 / W6。

使い方: txt2rtf.py 入力.txt 出力.rtf
"""
import sys


def esc(text):
    out = []
    for ch in text:
        code = ord(ch)
        if ch in "\\{}":
            out.append("\\" + ch)
        elif code < 0x80:
            out.append(ch)
        elif code > 0xFFFF:
            # BMP 外はサロゲートペアで書く
            code -= 0x10000
            for unit in (0xD800 + (code >> 10), 0xDC00 + (code & 0x3FF)):
                out.append("\\u%d?" % (unit - 0x10000))
        else:
            # RTF の \u は符号付き16bit整数
            out.append("\\u%d?" % (code - 0x10000 if code > 0x7FFF else code))
    return "".join(out)


def convert(src):
    lines = [
        "{\\rtf1\\ansi\\ansicpg1252\\uc1\\deff0",
        "{\\fonttbl{\\f0\\fnil\\fcharset128 HiraKakuPro-W3;}{\\f1\\fnil\\fcharset128 HiraKakuPro-W6;}}",
        "\\paperw11900\\paperh16840\\margl1440\\margr1440\\margt1440\\margb1440",
        "\\pard\\f0\\fs24\\sl320\\slmult1",
    ]
    for raw in src.splitlines():
        if raw.startswith("# "):
            lines.append("{\\f1\\fs34 %s}\\par" % esc(raw[2:]))
        elif raw.startswith("## "):
            lines.append("\\par{\\f1\\fs28 %s}\\par" % esc(raw[3:]))
        else:
            lines.append("%s\\par" % esc(raw))
    lines.append("}")
    # 改行は CR でも LF でも RTF 的には無視されるが、Tiger の流儀に合わせて LF
    return "\n".join(lines) + "\n"


def main():
    if len(sys.argv) != 3:
        sys.exit("使い方: txt2rtf.py 入力.txt 出力.rtf")
    with open(sys.argv[1], encoding="utf-8") as f:
        rtf = convert(f.read())
    rtf.encode("ascii")  # ASCII 以外が混ざっていたらここで例外にする
    with open(sys.argv[2], "w", encoding="ascii", newline="\n") as f:
        f.write(rtf)


if __name__ == "__main__":
    main()
