#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
env_file="${1:-$REPO_ROOT/deploy/env.production.example}"
[ -f "$env_file" ] || { echo "ERROR: image environment file not found: $env_file" >&2; exit 1; }

image_lines="$(sed -n '/^OPENWA_IMAGE=/p' <"$env_file")"
[ -n "$image_lines" ] || { echo 'ERROR: exactly one OPENWA_IMAGE entry is required' >&2; exit 1; }
line_count="$(printf '%s\n' "$image_lines" | awk 'END { print NR }')"
[ "$line_count" -eq 1 ] || { echo 'ERROR: duplicate OPENWA_IMAGE entries are not allowed' >&2; exit 1; }

image_ref="${image_lines#OPENWA_IMAGE=}"
image_pattern='^(docker\.io/rmyndharis/openwa|ghcr\.io/brunova-engineering/brunova-openwa)@sha256:[a-f0-9]{64}$'
[[ "$image_ref" =~ $image_pattern ]] || {
  echo 'ERROR: OPENWA_IMAGE must be an approved repository pinned to an immutable sha256 digest' >&2
  exit 1
}

printf '%s\n' "$image_ref"
