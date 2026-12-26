# Cloudflare Workers + Slim-D1 + R2 (`CF10PK02`) Starter

Reference template for keeping multi-million-row datasets fast and affordable on **Cloudflare Workers + D1 + R2** using **[CF-10 DB-Stream](https://coreforge10.com/db-stream/)** (`coreforge-cf10-db`, U.S. & International Patent Pending).

## Why This Pattern Exists
Large JSONL/CSV imports into serverless SQLite / Cloudflare D1 often hit two walls:
1. **Shuffled B-tree page splits & HTTP batch timeouts** when AI coding agents emit unsorted `INSERT` loops.
2. **D1 10 GB storage ceilings** when wide payload columns live inside the hot lookup index.

`CF-10 DB-Stream` compiles local JSONL offline (`0` outbound sockets during compilation) into:
- **Presorted `WITHOUT ROWID` D1 SQL batches** (`353 -> 283` chunks `-19.83%` on a `66,860`-row Alamance NC fixture; `4.27x` Slim-D1 shrinkage on `50k` SaaS Orders with 3-engine SHA-256 parity).
- **Split-Tier Slim-D1 + R2 `CF10PK02` range packs** (`-72.7%` local SQLite hot-table bytes / `-60.8%` combined in an `11.54M`-row, 67-county Florida split-tier SQLite shadow experiment), paired with a zero-dependency Worker runtime reader (`cf10-db export-reader --out ./src/reader.mjs`) measured at **`2` R2 range `GET`s** for `33` consecutive synthetic rows across `3` adjacent blocks in a hosted Worker+D1+R2 canary ([full methodology & limits](https://coreforge10.com/benchmarks/#db-stream-benchmarks)).

## 60-Second Quickstart

```bash
git clone https://github.com/HalMaor/cloudflare-slim-d1-r2-starter.git
cd cloudflare-slim-d1-r2-starter
npm run compile
```

`npm run compile` automatically installs `cf10-db` if missing (`$0.00` 14-day local trial under [CF10-TERMS-EULA-1.3](https://coreforge10.com/terms/), or zero-second-key automatic unlock on machines with `CoreForge 10`), compiles `./fixtures/orders.sample.jsonl` into `./dist-d1` and `./dist-pack`, and exports `./src/reader.mjs` under [READER-COMPANION-LICENSE.txt](https://coreforge10.com/READER-COMPANION-LICENSE.txt).

## Install `cf10-db` via Any OS Store or AI IDE
- **macOS (Notarized `.pkg` or Homebrew):** `brew install --cask HalMaor/tap/cf10-db`
- **Ubuntu / Debian (`apt`):**
  ```bash
  curl -fsSL https://codeforge-cf10-hub.albatross-weather-storm-catalog.workers.dev/apt/gpg.key | sudo tee /usr/share/keyrings/coreforge10-archive-keyring.gpg >/dev/null
  echo "deb [arch=amd64 signed-by=/usr/share/keyrings/coreforge10-archive-keyring.gpg] https://codeforge-cf10-hub.albatross-weather-storm-catalog.workers.dev/apt stable main" | sudo tee /etc/apt/sources.list.d/coreforge10.list
  sudo apt-get update && sudo apt-get install -y coreforge-cf10-db
  ```
- **VS Code / Cursor / Windsurf / Claude / Codex / Gemini MCP:** `coreforge10.coreforge-cf10-db` or `.mcp.json` (`npx -y coreforge-cf10-db`)
- **4,096-Row Checkpoint-Resume Local Correctness Challenge:** [`CF10-DB-STREAM-LOCAL-REPLAY-PILOT.zip`](https://coreforge10.com/eval/CF10-DB-STREAM-LOCAL-REPLAY-PILOT.zip)
