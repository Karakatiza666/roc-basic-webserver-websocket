#!/usr/bin/env bash
# Writes dist/<hash>.tar.zst, lists its files, and prints its path and its release URL.
# Usage: ROC=/path/to/roc scripts/bundle.sh [version]. The default version is the tag of HEAD.
set -euo pipefail
ROC="${ROC:-roc}"
cd "$(dirname "$0")/.."
export ROC_CACHE_DIR="${ROC_CACHE_DIR:-$PWD/.cache/roc}"
version="${1:-$(git describe --tags --exact-match 2>/dev/null || echo '<version>')}"

# A bundle must not depend on a local path (the TODO in src/main.roc).
if grep -qE '^[[:space:]]*[a-z_]+: "(\.|/)' src/main.roc; then
	echo "src/main.roc has a path dependency: use the release URL" >&2
	exit 1
fi

rm -rf dist
mkdir dist
"$ROC" bundle src/main.roc src/package.toml --output-dir dist >&2
asset=$(echo dist/*.tar.zst)
zstd -dc "$asset" | tar -t >&2
echo "asset: $asset"
echo "url: https://github.com/Karakatiza666/roc-basic-webserver-websocket/releases/download/$version/$(basename "$asset")"
