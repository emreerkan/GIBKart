#!/bin/zsh
# Renders scripts/icon.svg into the extension's icons and the app icon. Needs Google Chrome.
set -euo pipefail
ROOT=${0:a:h:h}
SET=$ROOT/Safari/App/Assets.xcassets/AppIcon.appiconset
TMP=$(mktemp -d)
mkdir -p $SET
print -r -- "<style>body{margin:0}svg{display:block;width:1024px;height:1024px}</style>$(<$ROOT/scripts/icon.svg)" > $TMP/icon.html
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless=new --user-data-dir=$TMP/profile --no-first-run \
  --hide-scrollbars --force-device-scale-factor=1 --window-size=1024,1024 --default-background-color=00000000 \
  --screenshot=$TMP/icon.png file://$TMP/icon.html 2>/dev/null
for size in 48 128; do sips -z $size $size $TMP/icon.png --out $ROOT/extension/icon-$size.png >/dev/null; done
for size in 16 32 64 128 256 512 1024; do sips -z $size $size $TMP/icon.png --out $SET/$size.png >/dev/null; done
