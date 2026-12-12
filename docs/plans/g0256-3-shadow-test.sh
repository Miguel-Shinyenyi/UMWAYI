#!/usr/bin/env bash
# Repo: UMWAYI (hub), path docs/plans/g0256-3-shadow-test.sh, new.
# Step 3: the first shadow test of the panel on the laptop. It starts the goal loop through the driver for one slice,
# then the panel votes on what waits (pull requests, plans, answers) and nothing is merged or approved by it.
#     bash g0256-3-shadow-test.sh CLAUDE_AGENT MUSE_AGENT OPENCODE_AGENT [SECONDS] [ROOT]
#     for example: bash g0256-3-shadow-test.sh u-guide2 u-muse u-opencode
# The Claude Code name may be the guide or the builder: with pull request 371 the member of the author's helper sits out.
# The three names are agents of ROOT/agents.yaml, one each of Claude Code (platform claude-code), Muse Code (platform
# muse) and OpenCode (platform opencode). With any other three the panel does nothing and says so.
# It spends real credits: the loop builds what is approved, and each vote is two helper runs.
set -e
[ $# -ge 3 ] || { echo "usage: bash g0256-3-shadow-test.sh CLAUDE_AGENT MUSE_AGENT OPENCODE_AGENT [SECONDS] [ROOT]"; exit 64; }
A="$1"; B="$2"; C="$3"; SECONDS_="${4:-1800}"; ROOT="${5:-$HOME/workspace/umwayi-self}"
HOME_DIR="$HOME/workspace/umwayi-home"
# The project's cap for one day, in UU. Every run in the root counts toward it, also runs outside a slice. The owner
# sets it: UMWAYI_DAILY_CAP_UU=2500 bash g0256-3-shadow-test.sh ...   (300 when not given)
CAP="${UMWAYI_DAILY_CAP_UU:-300}"
case "$CAP" in ''|*[!0-9]*) echo "UMWAYI_DAILY_CAP_UU must be a whole number"; exit 64;; esac
# The panel acts (the owner, 2026-12-12): UMWAYI_PANEL_ACTS=1 lets the panel approve plans, answer retries and merge
# pull requests from its first vote (panel_after 0). It needs umwayi-os pull request 371 in ROOT and the owner's Yes
# rules for panel_approve, panel_answer and goal_merge in ROOT/rules.yaml; without a rule the panel still only votes.
# Not given, the panel only votes, as before.
ACTS=""; NEEDED=20
if [ "${UMWAYI_PANEL_ACTS:-0}" = "1" ]; then ACTS=', "panel_merges": true, "panel_approves": true, "panel_after": 0'; NEEDED=0; fi
# Slices one after another (umwayi-os pull request 371): UMWAYI_SLICES=6 keeps starting a new slice while the last one
# moved something, the stop flag is not set and the cap is not reached. 1 when not given, as before.
SLICES="${UMWAYI_SLICES:-1}"
case "$SLICES" in ''|*[!0-9]*) echo "UMWAYI_SLICES must be a whole number from 1 to 24"; exit 64;; esac
MORE=""; if [ "$SLICES" != "1" ]; then MORE="--slices $SLICES"; fi
mkdir -p "$HOME_DIR"
[ -e "$HOME_DIR/root" ] || ln -s "$ROOT" "$HOME_DIR/root"
cd "$ROOT"
python3 - "$A" "$B" "$C" <<'PY'
import sys
from deploy import shadow
word = shadow.panel_problem(".", sys.argv[1:4])
if word:
    print(f"No: these three are no panel ({word}). {shadow.PANEL_TEXT}")
    print("Platforms found:", dict(zip(sys.argv[1:4], shadow.platforms_of(".", sys.argv[1:4]))))
    sys.exit(2)
print("The panel is one agent of each helper.")
PY
REPO="$(git remote get-url origin | sed 's#git@github.com:#https://github.com/#; s#\.git$##')"
cat > "$HOME_DIR/projects.json" <<JSON
{"version": 1, "projects": [{"id": "self", "kind": "self", "repo": "$REPO", "branch_prefix": "umwayi/",
  "volume": "umwayi-project-self", "queue_file": "queue.md", "daily_cap_uu": $CAP, "schedule": "0 */6 * * *",
  "enabled": true, "panel": ["$A", "$B", "$C"]$ACTS}]}
JSON
python3 -m deploy.projects check "$HOME_DIR/projects.json"
echo "--- one slice of $SECONDS_ seconds. To end it early from another terminal:"
echo "    cd $ROOT && python3 -m deploy.driver stop self --home $HOME_DIR --projects $HOME_DIR/projects.json"
python3 -m deploy.driver go self --home "$HOME_DIR" --projects "$HOME_DIR/projects.json"
python3 -m deploy.driver run self --home "$HOME_DIR" --projects "$HOME_DIR/projects.json" --slice-seconds "$SECONDS_" $MORE || echo "--- the slice ended with exit $?"
echo "--- shadow rows so far:"
if [ "$NEEDED" = "0" ]; then python3 -m deploy.shadow report "$HOME_DIR/panel-shadow.jsonl" 0
else python3 -m deploy.shadow report "$HOME_DIR/panel-shadow.jsonl"; fi
echo "--- the end review of the root:"
python3 -m deploy.review "$ROOT" --cap 300
