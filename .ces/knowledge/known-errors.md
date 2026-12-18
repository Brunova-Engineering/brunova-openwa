# Known errors

## Checkout review (2026-12-18)

A dashboard credential file and a production environment file are separate local inputs. Authentication or session readiness must be checked through the appropriate runtime health boundary. Source tests alone establish code behavior.

Use the cited tests and current source contract to reproduce a reported failure. Record the observed symptom, exact boundary, confirmed cause, correction and target verification when a new incident is established.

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
