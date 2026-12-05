#!/usr/bin/env bash
# Cloudflare Pages build script for 追风笔记 (Oink / Hugo Modules)
#
# Why this exists:
#   - The site uses Hugo Modules (go.mod pulls github.com/pgsty/oink), which
#     requires the Go toolchain at build time to resolve modules.
#   - Cloudflare Pages build environment does NOT ship Go by default, and its
#     managed Hugo is not pinned. Oink v1.8.0 needs Go 1.27.4+ and Hugo 0.170+;
#     styles are plain CSS now, so the standard Hugo edition is sufficient.
#   So we pin both here, then build.
#
# Usage (CF Pages dashboard -> Build command):  bash scripts/build-cf.sh
# Output directory in CF:  public
set -euo pipefail

GO_VERSION=1.27.4
HUGO_VERSION=0.171.0

echo ">> Installing Go ${GO_VERSION}"
curl -fsSL "https://go.dev/dl/go${GO_VERSION}.linux-amd64.tar.gz" -o /tmp/go.tgz
tar -C /tmp -xzf /tmp/go.tgz
export PATH="$PATH:/tmp/go/bin"

echo ">> Installing Hugo ${HUGO_VERSION} (standard edition; no Sass compiler needed)"
curl -fsSL "https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}/hugo_${HUGO_VERSION}_linux-amd64.tar.gz" -o /tmp/hugo.tgz
tar -C /tmp -xzf /tmp/hugo.tgz

# 与本地/CI 完全同一条构建链：严格零 WARN 校验 + 域名剥离。
# build.sh 通过 HUGO 环境变量使用这里下载的 pinned Hugo；
# baseURL 用 hugo.yaml 默认值，构建后统一剥离 88ok.github.io 为根相对，
# 使同一份产物既可用于 *.pages.dev，也可用于后续绑定的任意自定义域名。
echo ">> Building via scripts/build.sh"
HUGO=/tmp/hugo bash "$(dirname "$0")/build.sh"
