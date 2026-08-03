# Screenshot evidence — status

This folder contains 8 of the 14 figures referenced in the final report. They are
renamed to indicate which report figure(s) they correspond to.

## Included here

| File | Corresponds to |
|---|---|
| figure04-06_mc_install_and_bucket_creation.png | Figures 4-6 (mc client install, immutable bucket creation) |
| figure06_bucket_retention_confirmed.png | Figure 6 (retention policy confirmation) |
| figure08-09_ransomware_simulation_and_note.png | Figures 8-9 (simulated encryption + ransom note) |
| figure10_backup_unaffected.png | Figure 10 (backup queried, confirmed clean) |
| figure11a_delete_marker_created.png | Part of Figure 11 (first delete attempt → delete marker) |
| figure11b_worm_protected_error.png | Figure 11 (targeted deletion rejected — key result) |
| figure12-13_vulnerable_bucket_deletion.png | Figures 12-13 (control bucket, deletion succeeds) |
| figure14_recovery_timing.png | Figure 14 (recovery timing and integrity check) |

## Still needed

The report's **Figures 1-2** (Docker installation steps) and standalone **Figure 3**
(MinIO server container deployment) were captured separately and aren't included
in this batch — add the original screenshots for those steps here directly,
named e.g. `figure01_docker_install.png`, `figure02_docker_install_complete.png`,
`figure03_minio_deploy.png`, so the repo evidence matches the report 1:1.

## Before final submission

Figures 1/2 and 5/6 in the current report draft share duplicate captions
("Installing Docker on Ubuntu server" / "Creating immutable bucket and applying
a compliance-mode" each used twice). Give each a distinct caption describing
what's different in that specific screenshot.
