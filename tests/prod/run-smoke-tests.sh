#!/usr/bin/env bash
set -euo pipefail

BASE_URL="${NYXOS_PROD_BASE_URL:?NYXOS_PROD_BASE_URL must be set}"

echo "=== Running NyxOS PROD Read-Only Smoke Tests against ${BASE_URL} ==="

echo "[1/2] Checking RS256 JWKS endpoint..."
curl -sf "${BASE_URL}/.well-known/jwks.json" | jq -e '.keys[0].alg == "RS256"' >/dev/null
echo "  PASS: Identity JWKS healthy"

echo "[2/2] Checking Ticketing public catalog endpoint..."
curl -sf "${BASE_URL}/api/v1/events/nyxos-opening-night/ticket-types" | jq -e 'length >= 1' >/dev/null
echo "  PASS: Ticketing catalog healthy"

echo "=== PROD SMOKE TESTS PASSED ==="