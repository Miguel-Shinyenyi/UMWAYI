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
# The panel as a list (umwayi-os pull request 384): UMWAYI_PANEL="name1,name2,..." names two to six agents of two or
# more helpers, in place of the three names above. A helper is added or removed in this list alone. Not given, the
# three names are the panel, as before.
PANEL_CSV="${UMWAYI_PANEL:-$A,$B,$C}"
case "$PANEL_CSV" in *[!A-Za-z0-9_.,-]*) echo "UMWAYI_PANEL must be agent names with commas between them"; exit 64;; esac
PANEL_JSON="\"$(printf '%s' "$PANEL_CSV" | sed 's/,/", "/g')\""
# The project's cap for one day, in UU. Every run in the root counts toward it, also runs outside a slice.
# Not given, it is the root's own limit for a day (the per_day line of: python3 -m umwayi budget status), so the
# owner's budget in the root is the one limit and no second, smaller guess stops a slice. The first cap of 300 was a
# guess: one task with its plan and the panel's votes costs about 650 to 750 UU, and one start reserves 600 UU.
# To set a smaller cap: UMWAYI_DAILY_CAP_UU=4000 bash g0256-3-shadow-test.sh ...
CAP="${UMWAYI_DAILY_CAP_UU:-}"
if [ -z "$CAP" ]; then
  CAP="$(cd "$ROOT" && python3 -m umwayi budget status 2>/dev/null | sed -n 's/^per_day: .*(limit \([0-9][0-9]*\) UU).*/\1/p' | head -1)"
  [ -n "$CAP" ] || { echo "The root's limit for a day could not be read. Set UMWAYI_DAILY_CAP_UU=N."; exit 64; }
  echo "The cap for today is the root's own limit for a day: $CAP UU."
fi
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
# Keeping on (umwayi-os pull request 376): UMWAYI_KEEP=1 starts the driver's keep command. It is started once and starts
# every next round of slices itself after a wait, until the stop command below is given. It runs while this terminal
# runs. Not given, one run of UMWAYI_SLICES slices, as before.
COMMAND="run"; if [ "${UMWAYI_KEEP:-0}" = "1" ]; then COMMAND="keep"; MORE=""; fi
# Builders take turns (umwayi-os pull request 376): UMWAYI_BUILDERS="name1,name2" names the agents of ROOT/agents.yaml
# that build in turn when the panel approves a plan. Not given, the builder of the last approved goal stays.
BUILDERS=""
if [ -n "${UMWAYI_BUILDERS:-}" ]; then
  case "$UMWAYI_BUILDERS" in *[!A-Za-z0-9_.,-]*) echo "UMWAYI_BUILDERS must be agent names with commas between them"; exit 64;; esac
  BUILDERS=", \"builders\": [\"$(printf '%s' "$UMWAYI_BUILDERS" | sed 's/,/", "/g')\"]"
fi
# Testers and guides take turns too (umwayi-os pull request 382): UMWAYI_TESTERS and UMWAYI_GUIDES, in the same form.
for PAIR in "testers:${UMWAYI_TESTERS:-}" "guides:${UMWAYI_GUIDES:-}"; do
  KEY="${PAIR%%:*}"; NAMES="${PAIR#*:}"
  [ -n "$NAMES" ] || continue
  case "$NAMES" in *[!A-Za-z0-9_.,-]*) echo "The $KEY must be agent names with commas between them"; exit 64;; esac
  BUILDERS="$BUILDERS, \"$KEY\": [\"$(printf '%s' "$NAMES" | sed 's/,/", "/g')\"]"
done
# Separate lanes (umwayi-os pull request 386): UMWAYI_LANES=1 runs planning, building and review side by side: one
# loop only plans, the others only build, and the panel acts during the slice. UMWAYI_LOOPS=N (1 to 4) is how many
# loops build side by side, each on another goal. Both need pull request 386 in ROOT: before it the project file is refused.
if [ "${UMWAYI_LANES:-0}" = "1" ]; then BUILDERS="$BUILDERS, \"lanes\": true"; fi
if [ -n "${UMWAYI_LOOPS:-}" ]; then
  case "$UMWAYI_LOOPS" in 1|2|3|4) BUILDERS="$BUILDERS, \"loops\": $UMWAYI_LOOPS";; *) echo "UMWAYI_LOOPS must be 1 to 4"; exit 64;; esac
fi
mkdir -p "$HOME_DIR"
[ -e "$HOME_DIR/root" ] || ln -s "$ROOT" "$HOME_DIR/root"
cd "$ROOT"
# The newest main first: the driver's own code is loaded once, when it starts, so the root is fast forwarded before
# that. Only a fetch and a fast-forward-only merge; a root that cannot take it is left as it is and one line says so.
if git fetch --quiet origin main && git merge --ff-only --quiet FETCH_HEAD; then
  echo "The root is at the main of origin: $(git rev-parse --short HEAD)."
else
  echo "The root was not fast forwarded (a change that is not committed, or no network). It starts on $(git rev-parse --short HEAD)."
fi
python3 - "$PANEL_CSV" <<'PY'
import sys
from deploy import shadow
names = sys.argv[1].split(",")
word = shadow.panel_problem(".", names)
if word:
    print(f"No: these are no panel ({word}). {shadow.PANEL_TEXT}")
    print("Platforms found:", dict(zip(names, shadow.platforms_of(".", names))))
    sys.exit(2)
print("The panel:", dict(zip(names, shadow.platforms_of(".", names))))
PY
REPO="$(git remote get-url origin | sed 's#git@github.com:#https://github.com/#; s#\.git$##')"
cat > "$HOME_DIR/projects.json" <<JSON
{"version": 1, "projects": [{"id": "self", "kind": "self", "repo": "$REPO", "branch_prefix": "umwayi/",
  "volume": "umwayi-project-self", "queue_file": "queue.md", "daily_cap_uu": $CAP, "schedule": "0 */6 * * *",
  "enabled": true, "panel": [$PANEL_JSON]$ACTS$BUILDERS}]}
JSON
python3 -m deploy.projects check "$HOME_DIR/projects.json"
echo "--- $COMMAND, with slices of $SECONDS_ seconds. To end it from another terminal:"
echo "    cd $ROOT && python3 -m deploy.driver stop self --home $HOME_DIR --projects $HOME_DIR/projects.json"
python3 -m deploy.driver go self --home "$HOME_DIR" --projects "$HOME_DIR/projects.json"
python3 -m deploy.driver "$COMMAND" self --home "$HOME_DIR" --projects "$HOME_DIR/projects.json" --slice-seconds "$SECONDS_" $MORE || echo "--- the driver ended with exit $?"
echo "--- shadow rows so far:"
if [ "$NEEDED" = "0" ]; then python3 -m deploy.shadow report "$HOME_DIR/panel-shadow.jsonl" 0
else python3 -m deploy.shadow report "$HOME_DIR/panel-shadow.jsonl"; fi
echo "--- the end review of the root:"
python3 -m deploy.review "$ROOT" --cap "$CAP"
