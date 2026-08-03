#!/bin/bash
# Reproduces the observable end-state of a ransomware attack on the
# production copy WITHOUT any real malicious code: renames files and
# overwrites content with a ransom-note-style message.
set -e
cd ~/production-data

for f in *.txt; do
  mv "$f" "$f.encrypted"
  echo "YOUR FILES HAVE BEEN ENCRYPTED - PAY 1 BTC TO RECOVER" > "$f.encrypted"
done

echo "--- Simulated attack complete. Production state: ---"
ls -la
cat customer_data.txt*

echo ""
echo "--- Immutable backup, queried directly (should be unaffected): ---"
mc cat localminio/immutable-backups/customer_data.txt
