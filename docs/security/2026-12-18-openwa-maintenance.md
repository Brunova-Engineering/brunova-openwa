# OpenWA dependency and image maintenance — 2026-12-18

## Scope and compatible updates

The dependency advisory jobs were failing against old root/dashboard lockfiles. Compatible patched resolutions and an `unzipper` override clear all HIGH/CRITICAL npm advisories without changing the pinned WhatsApp engine versions (`whatsapp-web.js` 1.34.7 and Baileys 7.0.0-rc14). Moderate root advisories remain visible in npm audit; the dashboard audit is clean.

The Node 22 trixie-slim base is updated to immutable index digest `sha256:8aab0e10f343ab58893adc2250a47ec2bd1d3bf0d255e2d971a3045abbaea4e1`. AMD64 Chrome is derived from the locked Puppeteer revision, eliminating the stale independently hardcoded browser version. The tested browser is Chrome 155.0.8059.79.

## Canonical deployment image and security policy

The deployment template and overlay scan now resolve the same immutable image. The resolver accepts only the original upstream namespace or Brunova's exact project-owned GHCR namespace, rejects duplicate/malformed/floating references, and does not execute environment content. Private registry access uses the repository-scoped GitHub Actions token.

Brunova's previously established minimal SQLite runtime is built by `brunova-poc-security.yml`. It omits FFmpeg, PostgreSQL backup tooling and the in-container npm operator CLI, as documented in the existing deployment profile. A manual maintenance build can publish a private candidate only after its image gate and runtime tests pass; publication does not deploy a service.

The overlay applies that same minimal-runtime policy to Brunova's own immutable image. Upstream full-profile images retain the strict all-HIGH/CRITICAL rejection. Both scans disable the legacy global ignore file and retain the complete Trivy report:

- Every fixable HIGH/CRITICAL finding fails, including findings that have a VEX statement.
- Every unresolved application-library HIGH finding fails, even without a published fix.
- Every CRITICAL finding needs an existing reviewed `not_affected` OpenVEX assertion bound to the exact scanned digest.
- Debian HIGH findings without a released fix remain reported as residual risk, under the existing minimal-runtime policy. They are not described as remediated or `not_affected`.

The maintenance build initially reported 88 OS records: one distinct CRITICAL and 36 distinct HIGH advisories, with zero fixable records and zero application-library HIGH/CRITICAL records. The remaining critical ID, CVE-2026-6653, has the pre-existing libxml2 execution-path VEX. The pinned-image smoke additionally rechecks FFmpeg absence, executable linkage, and the running browser's memory map to fail if that execution-path condition changes. Future image rebuilds must reevaluate their own report; these counts are not a permanent allowlist.

## Functional verification

Validation covers backend unit tests, script tests, dashboard tests/build/typecheck, PostgreSQL migrations, API smoke tests and hardened Compose startup. Image tests run the exact published artifact with an unprivileged user and an offline Puppeteer browser in a read-only container; the browser renders and reads a local document. Production credentials, sessions and messages are not part of these tests.

GitHub PR: <https://github.com/Brunova-Engineering/brunova-openwa/pull/41>

The pinned candidate is `ghcr.io/brunova-engineering/brunova-openwa@sha256:ed62f641daa9e88a1abd04f07eec4d626b7b9dcfe8c6c30fcae3220d4536ea62`, built from source commit `c1a30db80007a896affeaf93034e1976af1aee5a`. Subsequent source changes remove redundant type assertions and add validation/policy documentation. The registry digest passed a second scan and the browser/non-root smoke after publication.

Gated candidate build: <https://github.com/Brunova-Engineering/brunova-openwa/actions/runs/50409020841>
