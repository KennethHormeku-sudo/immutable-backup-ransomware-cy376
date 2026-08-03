#!/bin/bash
# Simulates an attacker who has obtained valid admin credentials attempting
# to permanently destroy the protected backup. Two stages:
#   1. A standard delete request (expected: creates a delete marker only)
#   2. A targeted delete of the real object version (expected: WORM-blocked)
set -e

echo "--- Stage 1: standard delete request ---"
mc rm localminio/immutable-backups/customer_data.txt || true

echo ""
echo "--- Stage 2: identify and target the real (non-marker) object version ---"
mc ls localminio/immutable-backups/customer_data.txt --versions

REAL_VERSION=$(mc ls localminio/immutable-backups/customer_data.txt --versions | grep PUT | awk '{print $6}')
echo "Real version ID: $REAL_VERSION"

echo ""
echo "--- Attempting targeted deletion of the protected version ---"
mc rm --version-id "$REAL_VERSION" localminio/immutable-backups/customer_data.txt
# Expected output: "Object is WORM protected and cannot be overwritten"
