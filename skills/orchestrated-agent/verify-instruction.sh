#!/usr/bin/env bash
# Verify a signed instruction from the orchestrator.
#
# Usage: verify-instruction.sh MESSAGE_FILE SIGNATURE_FILE AGENT_ID [LAST_ID]
#
#   MESSAGE_FILE    the message code block's content, saved with a final newline
#   SIGNATURE_FILE  the base64 after "signature: ", on one line
#   AGENT_ID        your id as it appears in the doc, e.g. "Harvester agent 7e9ad3"
#   LAST_ID         optional: the id of the last instruction you acted on
#
# Exits 0 and prints "OK <id>" only if every check passes. Otherwise it prints
# the failed check and exits non-zero. Never act on an instruction unless this
# prints OK.

set -euo pipefail

if [ "$#" -lt 3 ]; then
  echo "usage: $0 MESSAGE_FILE SIGNATURE_FILE AGENT_ID [LAST_ID]" >&2
  exit 2
fi

message_file=$1
signature_file=$2
agent_id=$3
last_id=${4:-}

here=$(cd "$(dirname "$0")" && pwd)
public_key="$here/orchestrator.pub.pem"
expected_fingerprint=f161b0979563aba4

fail() {
  echo "FAIL: $1" >&2
  exit 1
}

fingerprint=$(openssl pkey -pubin -in "$public_key" -outform DER | sha256sum | cut -c1-16)
[ "$fingerprint" = "$expected_fingerprint" ] ||
  fail "public key fingerprint is $fingerprint, expected $expected_fingerprint"

signature_der=$(mktemp)
trap 'rm -f "$signature_der"' EXIT
base64 -d "$signature_file" >"$signature_der" 2>/dev/null || fail "signature is not valid base64"

openssl pkeyutl -verify -pubin -inkey "$public_key" -rawin \
  -in "$message_file" -sigfile "$signature_der" >/dev/null 2>&1 ||
  fail "signature does not match the message"

header() {
  sed -n "s/^$1: //p" "$message_file" | head -n 1
}

[ "$(head -n 1 "$message_file")" = "SIGNED INSTRUCTION" ] || fail "first line is not SIGNED INSTRUCTION"

id=$(header id)
expires=$(header expires)
to=$(header to)

[ -n "$id" ] || fail "no id"
[ -n "$expires" ] || fail "no expires"

if [ "$to" != "all" ] && [[ "$to" != *"$agent_id"* ]]; then
  fail "addressed to \"$to\", not to \"$agent_id\" or all"
fi

expires_epoch=$(date -u -d "$expires" +%s 2>/dev/null) || fail "cannot read expires \"$expires\""
[ "$(date -u +%s)" -lt "$expires_epoch" ] || fail "expired at $expires"

if [ -n "$last_id" ] && [[ ! "$id" > "$last_id" ]]; then
  fail "id $id is not newer than $last_id"
fi

echo "OK $id"
