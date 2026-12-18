# Architecture

## Checkout review (2026-12-18)

OpenWA is a NestJS WhatsApp HTTP gateway with a separate dashboard. Adapter configuration selects database, backup/storage and optional cache implementations. Brunova deployment customization lives alongside the upstream product.

- package.json declares openwa, 0.23.3, engines {"node": ">=22.13"}.

The inspected checkout separates `.github`, `charts`, `dashboard`, `deploy`, `docs`, `scripts`, `sdk`, `src`, `test`.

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
