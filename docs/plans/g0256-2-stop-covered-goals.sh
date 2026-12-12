#!/usr/bin/env bash
# Repo: UMWAYI (hub), path docs/plans/g0256-2-stop-covered-goals.sh, new.
# Step 2: end the goals whose work is already merged. Since pull request 366 the goal loop gives a failed task a fix try
# by itself, so a failed task of merged work would be built again and spend budget. Stopping a goal only makes things
# safer and can be run by anyone; it is here for you to decide.
#     bash g0256-2-stop-covered-goals.sh [ROOT]            the goals with a failed or stopped task whose work is merged
#     bash g0256-2-stop-covered-goals.sh [ROOT] plans      also the seven old plans whose work is merged
set -e
ROOT="${1:-$HOME/workspace/umwayi-self}"
cd "$ROOT"
stop() { echo "--- $1: $2"; python3 -m umwayi goal stop "$1"; }
stop G-0120 "planning lock: merged as pull request 363"
stop G-0127 "one fix try on a code conflict: merged in pull request 366"
stop G-0131 "the loop marks its draft ready: merged in pull request 366"
stop G-0098 "the tester's reason: pull request 355 keeps it in the why file"
stop G-0089 "publish past the number commit: merged as goal G-0093"
stop G-0044 "fix loop: merged as goals G-0047 and G-0090"
stop G-0047 "its last task: merged as goal G-0090"
stop G-0048 "approve and answer during a run: merged as goal G-0063"
stop G-0049 "the same, and the number step: merged as goals G-0063 and G-0088"
stop G-0071 "the checker's error line: merged as goal G-0073"
stop G-0079 "the status log limit is 600 already"
if [ "$2" = "plans" ]; then
  # While any plan waits for approval the goal loop plans nothing new. These seven repeat work that is merged.
  stop G-0101 "repair before a new task: merged as goal G-0114"
  stop G-0104 "repair beside a builder: merged as pull requests 349 to 352"
  stop G-0105 "the same plan a second time"
  stop G-0117 "publish and the CI fix use the repair lock: merged as goal G-0116"
  stop G-0122 "planning lock: merged as pull request 363"
  stop G-0123 "the same plan a second time"
  stop G-0124 "the same plan a third time"
  echo "--- G-0062 (four outside interventions on pull requests) is not stopped here: read it with: python3 -m umwayi goal show G-0062"
fi
echo "done"
