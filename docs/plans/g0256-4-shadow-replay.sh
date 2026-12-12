#!/usr/bin/env bash
# Repo: UMWAYI (hub), path docs/plans/g0256-4-shadow-replay.sh, new.
# Step 4 (optional): the panel judges pull requests that are already merged, next to what you did with each.
#     bash g0256-4-shadow-replay.sh FIRST LAST BUILDER CLAUDE_AGENT MUSE_AGENT OPENCODE_AGENT [ROOT]
# BUILDER is the agent that built those pull requests; it must be one of the three and does not judge.
# Each pull request is two helper runs. Nothing is merged. Stop it with the kill switch: umwayi kill on
set -e
[ $# -ge 6 ] || { echo "usage: bash g0256-4-shadow-replay.sh FIRST LAST BUILDER CLAUDE_AGENT MUSE_AGENT OPENCODE_AGENT [ROOT]"; exit 64; }
ROOT="${7:-$HOME/workspace/umwayi-self}"
FILE="$HOME/workspace/umwayi-home/panel-shadow.jsonl"
mkdir -p "$HOME/workspace/umwayi-home"
cd "$ROOT"
python3 -m deploy.shadow replay "$ROOT" "$1" "$2" --builder "$3" --panel "$4" "$5" "$6" --file "$FILE"
python3 -m deploy.shadow report "$FILE"
