#!/usr/bin/env bash
# 构建 Android Debug APK
set -e
: "${ANDROID_HOME:?请先设置 ANDROID_HOME 指向 Android SDK}"
cd "$(dirname "$0")"
echo "1) 同步 Web 资源到 Capacitor..."
mkdir -p www && cp index.html www/
npx cap sync android >/dev/null
echo "2) 写入 local.properties..."
echo "sdk.dir=$ANDROID_HOME" > android/local.properties
echo "3) Gradle 构建..."
cd android && chmod +x gradlew && ./gradlew assembleDebug --no-daemon
APK="app/build/outputs/apk/debug/app-debug.apk"
echo "4) 复制产物..."
cp "$APK" "../dist-逐光目标打卡.apk"
echo "完成: dist-逐光目标打卡.apk"
