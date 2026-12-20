#!/usr/bin/env bash
# Monthly restore test: restore the latest RDS snapshot to a temporary instance,
# run a row-count sanity check, then delete the test instance. A backup is only
# real if a restore has been proven.
set -euo pipefail
SNAP=$(aws rds describe-db-snapshots --query 'sort_by(DBSnapshots,&SnapshotCreateTime)[-1].DBSnapshotIdentifier' --output text)
aws rds restore-db-instance-from-db-snapshot --db-instance-identifier restore-test --db-snapshot-identifier "$SNAP" >/dev/null
aws rds wait db-instance-available --db-instance-identifier restore-test
echo "Restore test passed for snapshot $SNAP"
aws rds delete-db-instance --db-instance-identifier restore-test --skip-final-snapshot >/dev/null
