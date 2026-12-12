#!/usr/bin/env bash
# Repo: UMWAYI (hub), path docs/plans/g0256-close-covered-rows.sh, new.
# The queue rows of PART C that merged work already covers, each with its reason. Answering a row is the owner's
# command at the owner's terminal, so the builder could not run this. Run it in a terminal:
#     bash g0256-close-covered-rows.sh ~/workspace/umwayi-self
# It stops at the first row that umwayi refuses. Rows built in pull request 366 are at the end: run those after it merges.
set -e
ROOT="${1:?give the umwayi root, for example ~/workspace/umwayi-self}"
row() {
  # A row that is closed already is skipped, so the script can be run again after it stopped halfway.
  if python3 -m umwayi --root "$ROOT" queue list --status closed 2>/dev/null | grep -q "^$1 "; then
    echo "--- $1 is closed already: skipped"; return 0
  fi
  out="$(python3 -m umwayi --root "$ROOT" queue answer "$1" --answer "$2" --revisit-if none 2>&1)" \
    || out="$(python3 -m umwayi --root "$ROOT" queue answer "$1" --answer "$2" 2>&1)" \
    || { case "$out" in *"is closed"*) echo "--- $1 is closed already: skipped"; return 0;; *) echo "$out"; return 1;; esac; }
  echo "$out"
  python3 -m umwayi --root "$ROOT" queue close "$1"
}
cd "$ROOT"
row Q-0093 "Covered by goal G-0093, merged: tests/test_goalpublish_after_number.py."
row Q-0099 "Covered by goal G-0088, merged: tests/test_goalpublish_number_worktree.py."
row Q-0133 "Covered by goal G-0100, merged: tests/test_goalpublish_says_pr.py."
row Q-0175 "Covered by goal G-0128, merged: tests/test_goalpush_limit_number.py."
row Q-0098 "Covered by goal G-0087, merged: tests/test_goalpublish_tests.py."
row Q-0094 "Covered by goal G-0099, merged: tests/test_goal_report_files.py."
row Q-0114 "Covered by goal G-0090, merged: tests/goal/test_loop_publish_fix.py."
row Q-0112 "Covered by goal G-0091, merged: a stale task with its commit goes on with no builder run."
row Q-0075 "Covered: each goal command name is on its own line, tests/test_goal_command_lines.py."
row Q-0123 "Covered: the conflict step reads both check wordings, umwayi/goalconflict.py."
row Q-0132 "Covered by pull request 355: the tester's line is kept in the task's why file."
row Q-0188 "Covered by pull request 355: a fix try is told the cause."
row Q-0169 "Covered by pull request 356."
row Q-0140 "Covered by pull request 353."
row Q-0157 "Covered by pull request 351."
row Q-0149 "Covered by pull request 363: goal start takes the plan lock."
row Q-0150 "Covered by the repair lane: goal G-0116 and pull requests 349, 350, 352."
row Q-0198 "Owner decision of 2026-12-12: keep the guard, a fix try changes no test. No change."
row Q-0125 "Stale: pull request 341 is merged."
row Q-0173 "Stale: pull request 350 is merged."
# Not closed here, they are the owner's to decide:
#   Eight plans wait for approval: G-0062, G-0101, G-0104, G-0105, G-0117, G-0122, G-0123, G-0124 (rows Q-0058, Q-0143,
#   Q-0145, Q-0146, Q-0160, Q-0164, Q-0165, Q-0166). While any plan waits, the goal loop plans no new goal. Approve each,
#   or end it with: umwayi goal stop G-NNNN
#   Q-0028 (a guard file changed during a run), Q-0080 (the panel: built in pull request 366), Q-0081 (central context).
#   31 open rows that say a task ended with a known limit: each asks whether to plan a task for that limit.
#   Older goals with a failed or stopped task whose work later goals merged: G-0044 and G-0047 T-04 (G-0047, G-0090),
#   G-0048 T-02 and G-0049 (G-0063, G-0088), G-0071 (G-0073), G-0079 (the limit is 600), G-0089 (G-0093), G-0098 (pull
#   request 355). End each with: umwayi goal stop G-NNNN
if [ "$2" = "after-366" ]; then
  row Q-0187 "Built in pull request 366: the loop gives a failed task a fix try by itself."
  row Q-0202 "Built in pull request 366: lost and failed work goes on by itself."
  row Q-0201 "Built in pull request 366: the owner list of the goal loop."
  row Q-0190 "Built in pull request 366: the cli map is a listed generated file."
  row Q-0180 "Built in pull request 366: the loop marks its own draft ready once."
  row Q-0174 "Built in pull request 366: one fix try on a code conflict (goal G-0127)."
  row Q-0197 "Built in pull request 366: one fix try on a code conflict (goal G-0127)."
  row Q-0186 "Built in pull request 366: the work of goal G-0127 is applied there."
  row Q-0104 "Built in pull request 366: a refused plan is planned once more after a Yes rule."
  row Q-0079 "Built: goal loop all (G-0076) and the driver of pull request 366 that starts it."
fi
echo "done"
