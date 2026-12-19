# Workflow

## Checkout review (2026-12-18)

Use npm run build:all for backend plus dashboard. Use the declared script, contract, SDK and documentation checks relevant to the changed surface. Consult the deployment README before any service operation.

Declared validation entry points are listed below. Run the subset required by the change and its dependencies.

- `package.json` provides `build` via `nest build`.
- `package.json` provides `build:all` via `nest build && npm run dashboard:build`.
- `package.json` provides `format:check` via `prettier --check "src/**/*.ts" "test/**/*.ts" "**/*.md"`.
- `package.json` provides `check:versions` via `node scripts/check-doc-versions.mjs`.
- `package.json` provides `check:dockerignore` via `node scripts/check-dockerignore.mjs`.
- `package.json` provides `check:chart` via `node scripts/check-chart-behaviour.mjs`.
- `package.json` provides `check:audit` via `node scripts/check-audit.mjs`.
- `package.json` provides `check:sdk-routes` via `node scripts/check-sdk-routes.mjs`.
- `package.json` provides `check:sdk-coverage` via `node scripts/check-sdk-coverage.mjs`.
- `package.json` provides `check:sdk-events` via `node scripts/check-sdk-events.mjs`.
- `package.json` provides `check:sdk-docs` via `node scripts/check-sdk-docs.mjs`.
- `package.json` provides `check:contract-shapes` via `node scripts/check-contract-shapes.mjs`.
- `package.json` provides `lint` via `eslint "{src,apps,libs,test}/**/*.ts"`.
- `package.json` provides `test` via `jest`.

Focused regression entry points include `sdk/javascript/test/client.test.ts`, `sdk/javascript/test/helpers.ts`, `sdk/javascript/test/labels-channels-catalog.test.ts`, `sdk/javascript/test/messages.test.ts`, `sdk/javascript/test/resources.test.ts`, `sdk/javascript/test/sessions.test.ts`.

For CES maintenance, inspect `ces activation . --json`, read the relevant domain, update verified durable facts, run `git diff --check` and confirm scoped Git publication. Machine activation is registered independently for each checkout.

## Source evidence

- [README.md](../../README.md)
- [AGENTS.md](../../AGENTS.md)
- [package.json](../../package.json)
- [docker-compose.yml](../../docker-compose.yml)
- [Dockerfile](../../Dockerfile)
- [docs/03-system-architecture.md](../../docs/03-system-architecture.md)
- [docs/19-plugin-architecture.md](../../docs/19-plugin-architecture.md)
- [docs/31-session-lifecycle-design.md](../../docs/31-session-lifecycle-design.md)
- [docs/operations/2026-10-17-brunova-deployment.md](../../docs/operations/2026-10-17-brunova-deployment.md)
- [sdk/javascript/test/client.test.ts](../../sdk/javascript/test/client.test.ts)
- [sdk/javascript/test/helpers.ts](../../sdk/javascript/test/helpers.ts)
- [sdk/javascript/test/labels-channels-catalog.test.ts](../../sdk/javascript/test/labels-channels-catalog.test.ts)
- [sdk/javascript/test/messages.test.ts](../../sdk/javascript/test/messages.test.ts)
- [sdk/javascript/test/resources.test.ts](../../sdk/javascript/test/resources.test.ts)
- [sdk/javascript/test/sessions.test.ts](../../sdk/javascript/test/sessions.test.ts)
- [.github/workflows/brunova-export-gated-image.yml](../../.github/workflows/brunova-export-gated-image.yml)
- [.github/workflows/brunova-overlay.yml](../../.github/workflows/brunova-overlay.yml)
- [.github/workflows/brunova-poc-security.yml](../../.github/workflows/brunova-poc-security.yml)
