#!/usr/bin/env bash
# build.sh — 追风笔记标准构建（本地 / GitHub Pages / 任意自定义域名通用）
#
# 用法：
#   bash scripts/build.sh                      # 本地构建，产物与域名解耦
#   bash scripts/build.sh --baseURL https://x/ # 如需也可临时覆盖 baseURL（剥离后无影响）
#
# 输出：public/ —— 全部内部链接为根相对，可部署到 github.io / *.pages.dev / 任意域名。
#
# 严格校验说明（Oink v1.4.0 起）：
#   主题要求 Hugo Extended ≥0.168.0，而 Hugo ≥0.168 会输出一条上游 LibSass
#   弃用警告（WARN），官方升级指南明确禁止 --panicOnWarning / HUGO_PANICONWARNING。
#   故严格校验改为：构建输出中除该已知警告外，出现任何 WARN 即失败——
#   与旧的 panicOnWarning 等效，但不误伤预期警告。
set -euo pipefail

cd "$(dirname "$0")/.."

HUGO="${HUGO:-hugo}"

LOG="$(mktemp)"
trap 'rm -f "$LOG"' EXIT

echo ">> Hugo 构建（$("$HUGO" version | cut -d" " -f1-2)）"
"$HUGO" --cleanDestinationDir --gc --minify --environment production --printPathWarnings "$@" 2>&1 | tee "$LOG"

echo ">> 严格校验：过滤已知 LibSass 弃用警告后应零 WARN"
UNEXPECTED="$(grep -E '^WARN' "$LOG" | grep -vi 'libsass' || true)"
if [ -n "$UNEXPECTED" ]; then
  echo "!! 发现非预期警告，构建失败："
  echo "$UNEXPECTED"
  exit 1
fi

echo ">> 剥离硬编码域名"
bash scripts/strip-domain.sh public

echo ">> 完成：public/ 已与域名解耦，可部署到任意域名"
