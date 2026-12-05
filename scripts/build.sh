#!/usr/bin/env bash
# build.sh — 追风笔记标准构建（本地 / GitHub Pages / 任意自定义域名通用）
#
# 用法：
#   bash scripts/build.sh                      # 本地构建，产物与域名解耦
#   bash scripts/build.sh --baseURL https://x/ # 如需也可临时覆盖 baseURL（剥离后无影响）
#
# 输出：public/ —— 全部内部链接为根相对，可部署到 github.io / *.pages.dev / 任意域名。
#
# 严格校验说明（Oink v1.8.0 起）：
#   主题已迁移到纯 CSS，不再编译 Sass，构建链条不应产生任何 WARN。
#   官方升级指南明确禁止 --panicOnWarning / HUGO_PANICONWARNING，
#   故沿用日志过滤实现同等严格度：出现任何 WARN 即构建失败。
set -euo pipefail

cd "$(dirname "$0")/.."

HUGO="${HUGO:-hugo}"

LOG="$(mktemp)"
trap 'rm -f "$LOG"' EXIT

echo ">> Hugo 构建（$("$HUGO" version | cut -d" " -f1-2)）"
"$HUGO" --cleanDestinationDir --gc --minify --environment production --printPathWarnings "$@" 2>&1 | tee "$LOG"

echo ">> 严格校验：构建日志应零 WARN"
UNEXPECTED="$(grep -E '^WARN' "$LOG" || true)"
if [ -n "$UNEXPECTED" ]; then
  echo "!! 发现构建警告，构建失败："
  echo "$UNEXPECTED"
  exit 1
fi

echo ">> 剥离硬编码域名"
bash scripts/strip-domain.sh public

echo ">> 完成：public/ 已与域名解耦，可部署到任意域名"
