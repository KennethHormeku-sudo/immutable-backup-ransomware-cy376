# Evaluating Immutable Backup Strategies Against Ransomware Scenarios

**Course:** CY376 — Networking Security Auditing and Monitoring
**Team Role:** Blue Team
**Author:** Kenneth Komlatse Hormeku
**Index Number:** FCM.41.018.150.23
**Institution:** University of Mines and Technology, Tarkwa

## Summary

This project evaluates immutable, WORM-protected backup storage (via S3-style Object Lock) as a defensive control against ransomware attacks that specifically target backup infrastructure for destruction. A lab environment was built using MinIO (an S3-compatible object storage server) running in Docker on an Ubuntu Server VM, configured with Object Lock in Compliance mode.

A simulated ransomware attack was carried out against representative production data, followed by direct attempts — using valid administrative credentials — to delete the corresponding backup, including a targeted attempt against the specific protected object version. The immutable bucket rejected every deletion attempt; an identical unprotected control bucket allowed the same command to succeed instantly. Recovery from the protected backup completed in under 0.11 seconds with zero data loss.

Full methodology, evidence, and analysis are in the [final report](docs/Immutable_Backup_Ransomware_Report.pdf).

## Tools Used

| Tool | Purpose |
|---|---|
| VMware Workstation | Hypervisor for the isolated lab VM |
| Ubuntu Server 24.04 LTS | Lab guest operating system |
| Docker | Container runtime for the MinIO server |
| MinIO (Community Edition) | S3-compatible object storage with Object Lock / WORM support |
| MinIO Client (`mc`) | Command-line administration of buckets, retention, and object versions |

## How to Run This Lab

1. Provision an Ubuntu Server 24.04 LTS VM (NAT networking recommended for isolation).
2. Install Docker:
   ```bash
   sudo apt update && sudo apt install -y docker.io docker-compose
   sudo systemctl enable --now docker
   ```
3. Start MinIO (see [`configs/minio-docker-run.sh`](configs/minio-docker-run.sh)):
   ```bash
   bash configs/minio-docker-run.sh
   ```
4. Install the MinIO Client and create the immutable bucket (see [`scripts/setup-immutable-bucket.sh`](scripts/setup-immutable-bucket.sh)):
   ```bash
   bash scripts/setup-immutable-bucket.sh
   ```
5. Run the attack simulation and evidence-gathering scripts in [`scripts/`](scripts/) in order:
   - `01-create-production-data.sh`
   - `02-simulate-ransomware.sh`
   - `03-attempt-deletion-immutable.sh`
   - `04-attempt-deletion-vulnerable.sh`
   - `05-recover-and-time.sh`
6. Optional: `scripts/reset-demo.sh` restores a clean starting state to re-run the whole flow.

## Repository Structure

```
.
├── README.md
├── .gitignore
├── configs/          # Docker run commands, MinIO/bucket configuration
├── scripts/          # All lab automation scripts (setup, attack simulation, recovery, reset)
├── src/              # (reserved — no application source code in this project; lab is script-driven)
├── docs/             # Final report (PDF), architecture diagram
└── evidence/
    └── screenshots/  # Numbered figures referenced in the report (Figure 1-9)
```

## Key Screenshots

See [`evidence/screenshots/`](evidence/screenshots/) for the full set. The final report ([`docs/Immutable_Backup_Ransomware_Report.pdf`](docs/Immutable_Backup_Ransomware_Report.pdf)) numbers these sequentially as Figures 1-14, in this order:

- Figures 1-2 — Docker installation on Ubuntu Server
- Figure 3 — MinIO server container deployed
- Figure 4 — MinIO Client (`mc`) installed and connected
- Figures 5-6 — Immutable bucket created with Object Lock, Compliance mode configured
- Figure 7 — Baseline production dataset backed up
- Figure 8 — Simulated ransomware encryption script executed
- Figure 9 — Ransom-note content confirmed on the production copy
- Figure 10 — Immutable backup queried directly, confirmed unaffected
- Figure 11 — **Targeted deletion rejected: "Object is WORM protected and cannot be overwritten"**
- Figure 12 — Identical attack set up against the unprotected control bucket
- Figure 13 — Deletion succeeded on the control bucket (no protection)
- Figure 14 — Recovery timing (~0.106s) and data integrity verification

> Note: Figures 1/2 and 5/6 currently share duplicate captions in the report — each should describe what's different in that specific screenshot before final submission.

## Notes on Data

All data used in this lab is synthetic/simulated (dummy customer, financial, and HR file contents created for testing purposes only). No real, production, or third-party data was used at any point.

## Academic Integrity

This is original work produced for CY376. Third-party tools used (Docker, MinIO, MinIO Client) are open-source software, used per their respective licenses and documented in the References section of the final report.
