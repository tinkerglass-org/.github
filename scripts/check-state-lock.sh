#!/usr/bin/env bash
set -euo pipefail

: "${OPENTOFU_BUCKET:?Missing OPENTOFU_BUCKET}"
: "${AWS_ENDPOINT_URL_S3:?Missing AWS_ENDPOINT_URL_S3}"
: "${AWS_REGION:?Missing AWS_REGION}"

tmp=$(mktemp -d)
key="github/lock-probe-${GITHUB_RUN_ID:?}-${GITHUB_RUN_ATTEMPT:?}"
created=false
cleanup() {
  if [ "$created" = true ]; then
    aws s3api delete-object --bucket "$OPENTOFU_BUCKET" --key "$key" >/dev/null
  fi
  rm -f "$tmp/body" "$tmp/error" "$tmp/config"
  rmdir "$tmp"
}
trap cleanup EXIT

printf '[default]\ns3 =\n    addressing_style = path\n' > "$tmp/config"
export AWS_CONFIG_FILE="$tmp/config"
export AWS_PAGER=""
printf 'OpenTofu conditional-write probe\n' > "$tmp/body"

aws s3api put-object --bucket "$OPENTOFU_BUCKET" --key "$key" \
  --body "$tmp/body" --if-none-match '*' >/dev/null
created=true
if aws s3api put-object --bucket "$OPENTOFU_BUCKET" --key "$key" \
  --body "$tmp/body" --if-none-match '*' > /dev/null 2>"$tmp/error"; then
  echo "Backend ignored If-None-Match; safe state locking is unavailable." >&2
  exit 1
fi
if ! grep -Eq '\((PreconditionFailed|412)\)' "$tmp/error"; then
  cat "$tmp/error" >&2
  exit 1
fi
