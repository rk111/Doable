#!/bin/sh
# Railway start script for the Doable api service.
set -e
cd /app

# Doable requires DOABLE_KEK as base64 of exactly 32 bytes.
# If it was set as 64 hex characters (openssl rand -hex 32), convert it.
if printf %s "$DOABLE_KEK" | grep -Eq '^[0-9a-fA-F]{64}$'; then
  DOABLE_KEK=$(node -e 'process.stdout.write(Buffer.from(process.env.DOABLE_KEK,"hex").toString("base64"))')
  export DOABLE_KEK
fi

npx tsx services/api/src/db/migrate.ts
exec tmux-entrypoint api npx tsx services/api/src/index.ts
