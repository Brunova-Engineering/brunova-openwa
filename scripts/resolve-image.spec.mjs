import assert from 'node:assert/strict';
import { execFileSync, spawnSync } from 'node:child_process';
import { mkdtempSync, readFileSync, rmSync, writeFileSync } from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import test from 'node:test';
import { fileURLToPath } from 'node:url';

const repoRoot = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const resolver = path.join(repoRoot, 'deploy/scripts/resolve-image.sh');
const tempRoot = mkdtempSync(path.join(os.tmpdir(), 'openwa-image-resolver-'));
const digest = `sha256:${'a'.repeat(64)}`;

function writeEnv(contents) {
  const envPath = path.join(tempRoot, `env-${Math.random().toString(16).slice(2)}.txt`);
  writeFileSync(envPath, contents, { mode: 0o600 });
  return envPath;
}

function resolve(contents) {
  return execFileSync('bash', [resolver, writeEnv(contents)], { encoding: 'utf8' }).trim();
}

function rejects(contents) {
  const result = spawnSync('bash', [resolver, writeEnv(contents)], { encoding: 'utf8' });
  assert.notEqual(result.status, 0, `expected resolver to reject ${JSON.stringify(contents)}`);
}

test.after(() => rmSync(tempRoot, { recursive: true, force: true }));

test('resolves the exact pinned Docker Hub image reference', () => {
  const ref = `docker.io/rmyndharis/openwa@${digest}`;
  assert.equal(resolve(`# sample\nOPENWA_IMAGE=${ref}\nOTHER=value\n`), ref);
});

test('resolves the exact pinned Brunova GHCR image reference', () => {
  const ref = `ghcr.io/brunova-engineering/brunova-openwa@${digest}`;
  assert.equal(resolve(`OPENWA_IMAGE=${ref}\n`), ref);
});

test('rejects unapproved registries and repositories', () => {
  rejects(`OPENWA_IMAGE=ghcr.io/another-owner/brunova-openwa@${digest}\n`);
  rejects(`OPENWA_IMAGE=registry.example.com/rmyndharis/openwa@${digest}\n`);
  rejects(`OPENWA_IMAGE=docker.io/another-owner/openwa@${digest}\n`);
});

test('rejects floating tags and malformed digests', () => {
  rejects('OPENWA_IMAGE=docker.io/rmyndharis/openwa:latest\n');
  rejects(`OPENWA_IMAGE=docker.io/rmyndharis/openwa@sha256:${'a'.repeat(63)}\n`);
  rejects(`OPENWA_IMAGE=docker.io/rmyndharis/openwa@sha256:${'g'.repeat(64)}\n`);
});

test('rejects duplicate image entries', () => {
  const ref = `docker.io/rmyndharis/openwa@${digest}`;
  rejects(`OPENWA_IMAGE=${ref}\nOPENWA_IMAGE=${ref}\n`);
});

test('does not evaluate shell content from the environment file', () => {
  const marker = path.join(tempRoot, 'must-not-exist');
  const envPath = writeEnv(`OPENWA_IMAGE=$(touch ${marker})\n`);
  const result = spawnSync('bash', [resolver, envPath], { encoding: 'utf8' });
  assert.notEqual(result.status, 0);
  assert.equal(readFileSync(envPath, 'utf8'), `OPENWA_IMAGE=$(touch ${marker})\n`);
  assert.equal(spawnSync('test', ['-e', marker]).status, 1);
});

test('uses the checked-in production example when no path is supplied', () => {
  const expected = readFileSync(path.join(repoRoot, 'deploy/env.production.example'), 'utf8')
    .match(/^OPENWA_IMAGE=(.+)$/m)?.[1];
  assert.ok(expected);
  assert.equal(execFileSync('bash', [resolver], { encoding: 'utf8' }).trim(), expected);
});
