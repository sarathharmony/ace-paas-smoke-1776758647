# paas-smoke-app

A **parent app** scaffold. Other developers will clone this via
`ace createapp paas-smoke-app` once it's published to the ACE marketplace.

## Quick start

```sh
pnpm install
pnpm dev          # launches DevLay Master
```

Open DevLay in your browser. The **Parent-App Switch** is on by
default (because `ace.json` has `parentApp.mode: "build"`), so every
prompt you send to the agent ships with the parent-app rules attached.

## What lives where

| File | Purpose |
|------|---------|
| `ace.json` | Service declarations, ports, health checks, setup hook |
| `ace-setup.sh` | Ran before services start; `pnpm install` + anything else |
| `.cursor/rules/parent-app.mdc` | Rules Cursor/ACE agents follow while in this repo |

## Restart services

Use the DevLay restart bar, or call the engine gateway directly:

```sh
curl -X POST http://localhost:3002/api/run-setup
curl -X POST http://localhost:3002/api/services/restart \
  -H 'content-type: application/json' \
  -d '{"service": "all"}'
```

## Publish to the marketplace

1. `git remote add origin https://github.com/<you>/paas-smoke-app.git`
2. `git push -u origin main`
3. In DevLay, open the **Publish parent app** panel, pick a friendly
   name, and submit. It auto-promotes to the public marketplace.
