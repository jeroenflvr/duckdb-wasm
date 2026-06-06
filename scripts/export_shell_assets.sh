#!/usr/bin/env bash
#
# Export the locally-built DuckDB-Wasm + shell assets into another project so it
# can serve them instead of pulling from a CDN.
#
# Usage:
#   scripts/export_shell_assets.sh /path/to/other-project/public/vendor/duckdb
#
# Build the packages first:
#   corepack yarn workspace @duckdb/duckdb-wasm       build:debug
#   corepack yarn workspace @duckdb/duckdb-wasm-shell build:debug
#
set -euo pipefail

DEST="${1:-}"
if [[ -z "${DEST}" ]]; then
    echo "Usage: $0 <destination-directory>" >&2
    exit 1
fi

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DUCKDB_DIST="${REPO_ROOT}/packages/duckdb-wasm/dist"
SHELL_DIST="${REPO_ROOT}/packages/duckdb-wasm-shell/dist"

mkdir -p "${DEST}"

# DuckDB-Wasm: ESM entry + worker scripts + wasm modules (mvp/eh/coi variants)
cp "${DUCKDB_DIST}/duckdb-browser.mjs" "${DEST}/"
cp "${DUCKDB_DIST}/duckdb-browser-mvp.worker.js" "${DEST}/"
cp "${DUCKDB_DIST}/duckdb-browser-eh.worker.js" "${DEST}/"
cp "${DUCKDB_DIST}/duckdb-browser-coi.worker.js" "${DEST}/"
cp "${DUCKDB_DIST}/duckdb-browser-coi.pthread.worker.js" "${DEST}/"
cp "${DUCKDB_DIST}/duckdb-mvp.wasm" "${DEST}/"
cp "${DUCKDB_DIST}/duckdb-eh.wasm" "${DEST}/"
cp "${DUCKDB_DIST}/duckdb-coi.wasm" "${DEST}/"

# Shell: ESM entry + shell wasm module
cp "${SHELL_DIST}/shell.mjs" "${DEST}/"
cp "${SHELL_DIST}/shell_bg.wasm" "${DEST}/"

echo "Exported DuckDB-Wasm + shell assets to: ${DEST}"
