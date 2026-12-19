# Conventions

## Checkout review (2026-12-18)

Follow the Node engine in package.json. Keep API contracts, SDK coverage and dashboard changes consistent. Deployment credentials are stored in ignored local files under deploy.

Portable CES content is limited to the root routing instructions, `.ces/repository.json` and the six knowledge domains. `.ces/private/` is locally excluded by CES. Global model configuration and machine registry remain in the user CES home.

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
