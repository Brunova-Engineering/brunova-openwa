#!/bin/sh
# Smoke test: verify the unprivileged process and an offline browser in a read-only container.
# Usage: ./scripts/smoke-test-non-root.sh
# Requires Docker to be running locally.
set -e

# The Dockerfile pins the builder to $BUILDPLATFORM (BuildKit-injected) for multi-arch correctness,
# so the build requires BuildKit. It's the modern default, but force it on in case the host disabled it.
export DOCKER_BUILDKIT=1

# CI already builds the image; set OPENWA_SMOKE_IMAGE to reuse that tag instead of paying for a
# second build. Unset (the local default) keeps the original behaviour: build here, remove after.
IMAGE_TAG="${OPENWA_SMOKE_IMAGE:-openwa-test-non-root:smoke}"
BUILT_HERE=0

if [ -z "${OPENWA_SMOKE_IMAGE:-}" ]; then
  BUILT_HERE=1
  echo "==> Building test image..."
  docker build -t "$IMAGE_TAG" .
else
  echo "==> Using pre-built image: $IMAGE_TAG"
fi

# Only remove an image this script created — never one the caller handed us.
cleanup() {
  if [ "$BUILT_HERE" -eq 1 ]; then
    docker rmi "$IMAGE_TAG" > /dev/null 2>&1 || true
  fi
}

echo ""
echo "==> Checking process user inside container..."
# Override CMD with 'id' so docker-entrypoint.sh runs: exec gosu openwa id
USER_OUTPUT=$(docker run --rm "$IMAGE_TAG" id)
echo "    $USER_OUTPUT"

if echo "$USER_OUTPUT" | grep -q "uid=0(root)"; then
  echo "FAIL: process is running as root!" >&2
  cleanup
  exit 1
fi

if echo "$USER_OUTPUT" | grep -q "openwa"; then
  echo "PASS: process runs as openwa (non-root)"
else
  echo "FAIL: process is not running as the openwa user" >&2
  cleanup
  exit 1
fi

echo ""
echo "==> Verifying dumb-init is PID 1..."
PID1=$(docker run --rm "$IMAGE_TAG" sh -c 'cat /proc/1/comm 2>/dev/null || ps -p 1 -o comm= 2>/dev/null || echo unknown')
echo "    PID 1: $PID1"
if echo "$PID1" | grep -q "dumb-init"; then
  echo "PASS: dumb-init is PID 1"
else
  echo "WARN: PID 1 is '$PID1' (expected dumb-init) — check entrypoint chain"
fi

echo ""
echo "==> Verifying the browser with the installed Puppeteer driver..."
docker run --rm --interactive --network none --read-only \
  --tmpfs /tmp:rw,nosuid,nodev,size=256m \
  --tmpfs /app/data:rw,nosuid,nodev,size=64m \
  --shm-size=256m -e OPENWA_SMOKE_MINIMAL="${OPENWA_SMOKE_MINIMAL:-false}" "$IMAGE_TAG" node --input-type=module <<'JAVASCRIPT'
import assert from 'node:assert/strict';
import { readFileSync, existsSync } from 'node:fs';
import { spawnSync } from 'node:child_process';
import puppeteer from 'puppeteer';

assert.notEqual(process.getuid(), 0);
const browser = await puppeteer.launch({
  executablePath: process.env.PUPPETEER_EXECUTABLE_PATH,
  headless: true,
  args: ['--no-sandbox', '--disable-dev-shm-usage'],
});
try {
  const page = await browser.newPage();
  await page.setContent('<title>OpenWA browser smoke</title><main>ready</main>');
  assert.equal(await page.title(), 'OpenWA browser smoke');
  assert.equal(await page.$eval('main', (element) => element.textContent), 'ready');
  if (process.env.OPENWA_SMOKE_MINIMAL === 'true') {
    // Revalidate the sole remaining critical VEX condition against this exact artifact.
    assert.equal(existsSync('/usr/bin/ffmpeg'), false, 'FFmpeg invalidates the minimal-runtime VEX');
    for (const executable of [process.execPath, process.env.PUPPETEER_EXECUTABLE_PATH, 'sqlite3', 'gosu', 'dumb-init']) {
      const resolved = spawnSync('sh', ['-c', 'command -v "$1"', 'openwa-linkage-check', executable], { encoding: 'utf8' });
      assert.ifError(resolved.error);
      assert.equal(resolved.status, 0, `Missing executable: ${executable}`);
      const result = spawnSync('ldd', [resolved.stdout.trim()], { encoding: 'utf8' });
      assert.ifError(result.error);
      const linked = `${result.stdout}${result.stderr}`;
      assert.ok(result.status === 0 || (result.status === 1 && /not a dynamic executable|statically linked/.test(linked)), `Cannot inspect ${executable}: ${linked}`);
      assert.doesNotMatch(linked, /libxml2/, `${executable} loads libxml2`);
    }
    const maps = readFileSync(`/proc/${browser.process().pid}/maps`, 'utf8');
    assert.doesNotMatch(maps, /libxml2/, 'The live browser loads libxml2');
    console.log('PASS: minimal-runtime libxml2 VEX execution-path conditions remain true');
  }
  console.log(`PASS: ${await browser.version()} runs offline as an unprivileged user`);
} finally {
  await browser.close();
}
JAVASCRIPT

cleanup
echo ""
echo "All smoke tests passed!"
