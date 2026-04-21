#!/usr/bin/env bash
# ACE setup — runs before services start or restart.
# Invoked by `POST /api/run-setup` on the engine gateway and by
# `ace run` when services change. Keep it idempotent.
set -euo pipefail

echo "[ace-setup] installing dependencies…"

if command -v pnpm >/dev/null 2>&1; then
  pnpm install
elif command -v npm >/dev/null 2>&1; then
  npm install
else
  echo "[ace-setup] no package manager found — skipping install"
fi

# Add parent-app-specific setup below (migrations, codegen, seeding, etc.)

echo "[ace-setup] done"
