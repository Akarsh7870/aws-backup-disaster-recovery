# Automated Cloud Backup & Disaster Recovery — AWS
Post-MSc project: an automated backup and DR design for a small production workload. AWS Backup runs daily backups with 30-day retention and cross-region copy (eu-west-1 → eu-west-2); S3 versioning and lifecycle rules protect object data. A monthly scripted restore test proves recovery actually works, with documented targets of RPO 24h and RTO under 2 hours.

**Stack:** AWS Backup, S3 (versioning, lifecycle, cross-region replication), RDS snapshots, Bash, IAM.
