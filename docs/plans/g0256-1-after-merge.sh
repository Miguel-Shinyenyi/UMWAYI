#!/usr/bin/env bash
# Repo: UMWAYI (hub), path docs/plans/g0256-1-after-merge.sh, new.
# Step 1, after pull request 366 is merged: bring the umwayi root up to date and show where it stands.
#     bash g0256-1-after-merge.sh [ROOT]
set -e
ROOT="${1:-$HOME/workspace/umwayi-self}"
cd "$ROOT"
git pull --ff-only
echo "--- main is at: $(git log --oneline -1)"
python3 -m umwayi goal status | tail -40
echo "--- next: bash g0256-2-stop-covered-goals.sh, then bash g0256-close-covered-rows.sh $ROOT"
