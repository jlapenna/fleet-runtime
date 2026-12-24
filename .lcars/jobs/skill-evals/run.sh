#!/bin/sh
# Score this repository's skills once for a scheduled job. repo-skill-evals-job
# owns the at-most-once invocation, baseline and report publication.
set -eu

# Archive every run, failed ones included, to the shared Garage eval history with
# the garage-rclone profile from the LCARS skill-evals credential set.
# Three runs per case report pass@1, pass@k and pass^k.
set -- --root .agents/skills --runs 3 \
  --history-remote garage:eval-history \
  --history-rclone-config "${LCARS_JOB_SECRET_FILES_DIR:?LCARS garage-rclone credential is not delivered}/garage-rclone"
if command -v repo-skill-evals-job >/dev/null 2>&1; then exec repo-skill-evals-job "$@"; fi
exec node /opt/repo-tools/bin/skill-evals-job.mjs "$@"
