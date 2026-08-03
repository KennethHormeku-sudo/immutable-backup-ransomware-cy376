#!/bin/bash
# Restores clean production data from the immutable backup and measures
# Recovery Time Objective (RTO) using the shell's built-in `time` utility.
set -e
cd ~/production-data

rm -f *.encrypted

time mc cp localminio/immutable-backups/customer_data.txt \
    localminio/immutable-backups/finance_report.txt \
    localminio/immutable-backups/hr_data.txt ~/production-data/

echo "--- Verifying restored content ---"
cat customer_data.txt
cat finance_report.txt
cat hr_data.txt
