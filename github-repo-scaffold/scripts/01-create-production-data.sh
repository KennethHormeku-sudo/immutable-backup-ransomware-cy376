#!/bin/bash
# Creates a representative "production" dataset and backs it up to the
# immutable bucket, establishing a clean recovery point before any attack.
set -e

mkdir -p ~/production-data && cd ~/production-data
echo "Customer database export - Q3 2026" > customer_data.txt
echo "Financial report - confidential" > finance_report.txt
echo "Employee records" > hr_data.txt

mc cp ~/production-data/*.txt localminio/immutable-backups/
mc ls localminio/immutable-backups/
