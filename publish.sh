#!/usr/bin/env bash
# 推送源码到 GitHub 并把 exe/apk 作为 Release 附件发布
# 用法: GH_TOKEN=你的token GITHUB_USER=你的用户名 bash publish.sh [仓库名]
set -e

: "${GH_TOKEN:?请先设置 GH_TOKEN 环境变量}"
: "${GITHUB_USER:?请先设置 GITHUB_USER 环境变量}"
REPO="${1:-guang-goal-checkin}"
TAG="v1.0.0"

echo "==> 1) 检查/创建远程仓库"
if ! gh repo view "$GITHUB_USER/$REPO" >/dev/null 2>&1; then
  gh repo create "$REPO" --public --source=. --remote=origin --push
else
  git remote remove origin 2>/dev/null || true
  git remote add origin "https://x-access-token:${GH_TOKEN}@github.com/${GITHUB_USER}/${REPO}.git"
fi
echo "==> 2) 推送源码"
git push -u origin main

echo "==> 3) 创建 Release 并上传 apk / exe"
export GH_TOKEN
ASSETS=()
[ -f dist-逐光目标打卡.apk ] && ASSETS+=("dist-逐光目标打卡.apk")
[ -f dist-逐光目标打卡-Windows-x64.zip ] && ASSETS+=("dist-逐光目标打卡-Windows-x64.zip")
gh release create "$TAG" "${ASSETS[@]}" \
  --title "逐光目标打卡 v1.0.0" \
  --notes "首个正式版本：8类分类词汇中心（词汇/短语/运用互译/写作AI批改）+ 目标打卡 + 网络课程。提供 Windows x64 可执行程序与 Android APK。"

echo "==> 完成！仓库地址: https://github.com/${GITHUB_USER}/${REPO}"
