#!/usr/bin/env sh
set -eu

CF10_DB_BIN="${CF10_DB_BIN:-$(command -v cf10-db 2>/dev/null || echo "$HOME/.local/bin/cf10-db")}"
if [ ! -x "$CF10_DB_BIN" ]; then
  echo "cf10-db not found locally — installing CF-10 DB-Stream ($0.00 14-day local trial, no card)..."
  f="$(mktemp "${TMPDIR:-/tmp}/cf10-db-setup.XXXXXXXX")"
  trap 'rm -f -- "$f"' EXIT
  curl -fsSL https://codeforge-cf10-hub.albatross-weather-storm-catalog.workers.dev/install-db.sh -o "$f"
  sh "$f"
  CF10_DB_BIN="$HOME/.local/bin/cf10-db"
fi

rm -rf ./dist-d1 ./dist-pack ./src/reader.mjs ./src/READER-COMPANION-LICENSE.txt
"$CF10_DB_BIN" d1 compile ./schema/orders.d1.json ./fixtures/orders.sample.jsonl ./dist-d1 --portable
"$CF10_DB_BIN" pack --schema ./schema/orders.d1.json --input ./fixtures/orders.sample.jsonl --out ./dist-pack --codec deflate
"$CF10_DB_BIN" export-reader --out ./src/reader.mjs

echo "Compiled presorted D1 SQL batches -> ./dist-d1"
echo "Compiled R2 CF10PK02 cold pack    -> ./dist-pack"
echo "Exported Worker runtime reader    -> ./src/reader.mjs (+ READER-COMPANION-LICENSE.txt)"
