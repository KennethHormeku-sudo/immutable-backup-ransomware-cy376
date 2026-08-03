#!/bin/bash
# Control group: identical deletion command against an otherwise identical
# bucket that was NOT created with --with-lock. Isolates Object Lock as the
# causal factor behind the result observed in script 03.
set -e

mc mb localminio/vulnerable-backups
echo "This is a critical backup file - NOT immutable" > /tmp/vulnerable-test.txt
mc cp /tmp/vulnerable-test.txt localminio/vulnerable-backups/

echo "--- Attempting deletion (expected: succeeds immediately, no protection) ---"
mc rm localminio/vulnerable-backups/vulnerable-test.txt
mc ls localminio/vulnerable-backups/
