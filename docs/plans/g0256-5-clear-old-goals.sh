#!/usr/bin/env bash
# Repo: UMWAYI (hub), path docs/plans/g0256-5-clear-old-goals.sh, new.
# Step 5, found by the first shadow test on 2026-12-12: thirteen goals from the first weeks of the self-build still hold a
# stopped or failed task. Their work was merged long ago by later goals or outside pull requests. Since pull request 366
# the loop gives a failed task a fix try by itself and lists each halted goal for the owner, so these fill the owner list
# and one of them (G-0006) asks a question that holds everything else. Stopping a goal only makes things safer.
# It also records pull request 335 of goal G-0081 as merged (it merged on 2026-12-10), which the loop waits for.
#     bash g0256-5-clear-old-goals.sh [ROOT]
set -e
ROOT="${1:-$HOME/workspace/umwayi-self}"
cd "$ROOT"
stop() { echo "--- $1: $2"; python3 -m umwayi goal stop "$1" || echo "    (not stopped: read the line above)"; }
stop G-0005 "goal publish step 2: merged long ago, umwayi goal publish exists"
stop G-0006 "the same in two tasks; its open question is void"
stop G-0007 "the same as one task"
stop G-0008 "the same as one task"
stop G-0011 "goal publish step 2b: merged"
stop G-0012 "a task that needs the owner says why: merged, the why file exists"
stop G-0014 "the guide's check says why: merged"
stop G-0018 "enforce check reports Seatbelt on a Mac: merged"
stop G-0026 "umwayi goal sync: merged"
stop G-0027 "the same goal again"
stop G-0033 "the fix loop on the task's own branch: merged as goals G-0047 and G-0090"
stop G-0036 "finish the fix loop: merged as goal G-0090"
stop G-0061 "three small loops: its last task was stopped by the owner"
echo "--- G-0081 T-01: pull request 335 merged on 2026-12-10"
python3 -m umwayi goal merged G-0081 T-01 --commit cef2df4227d2eac6fb29b355758d6db098932cd7 || echo "    (not recorded: read the line above)"
echo "done"
