#!/bin/bash
# Restores a clean starting state so the full scenario (scripts 01-05) can
# be re-run repeatedly, e.g. for live demo practice.
set -e

echo "Cleaning up demo artefacts..."
rm -rf ~/production-data
mkdir -p ~/production-data

mc rb --force localminio/vulnerable-backups 2>/dev/null || true

echo "Customer database export - Q3 2026" > ~/production-data/customer_data.txt
echo "Financial report - confidential" > ~/production-data/finance_report.txt
echo "Employee records" > ~/production-data/hr_data.txt
mc cp ~/production-data/*.txt localminio/immutable-backups/

echo "Reset complete. Ready for another run."
mc ls localminio/immutable-backups/
