#!/bin/bash
# Installs the MinIO Client (mc) and creates the immutable, Compliance-mode
# locked bucket used as the primary test subject in this project.
set -e

curl -L -O https://dl.min.io/client/mc/release/linux-amd64/mc
chmod +x mc
sudo mv mc /usr/local/bin/

mc alias set localminio http://localhost:9000 admin admin12345

# --with-lock is required at bucket-creation time; Object Lock cannot be
# enabled retroactively on an existing bucket.
mc mb --with-lock localminio/immutable-backups
mc retention set --default COMPLIANCE "1d" localminio/immutable-backups

echo "Immutable bucket ready. Verifying retention config:"
mc retention info localminio/immutable-backups
