#!/usr/bin/env bash
# 在 Linux 上手动组装 Windows x64 Electron 可执行程序（不依赖 wine）
set -e
VER="28.3.3"
OUT="dist-逐光目标打卡-Windows-x64.zip"
TMP="/tmp/guang_exe_build"
URL="https://npmmirror.com/mirrors/electron/${VER}/electron-v${VER}-win32-x64.zip"
echo "1) 下载 Electron win32 二进制..."
mkdir -p "$TMP" && cd "$TMP"
[ -f electron-win.zip ] || curl -sL -o electron-win.zip "$URL"
echo "2) 解压并组装应用..."
rm -rf build && mkdir build && cd build
unzip -q ../electron-win.zip
mv electron.exe 逐光目标打卡.exe
mkdir -p resources/app
cp -r ../../index.html ../../main.js ../../package.json resources/app/ 2>/dev/null || \
  cp -r "$OLDPWD/index.html" "$OLDPWD/main.js" "$OLDPWD/package.json" resources/app/
echo "3) 打包 zip..."
zip -q -r "$OLDPWD/$OUT" .
echo "完成: $OUT"
