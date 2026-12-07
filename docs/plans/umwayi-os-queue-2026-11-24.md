# umwayi-os queue, refreshed 2026-12-08 (public copy)

The guide keeps the full queue in the video pack folder CLAUDE-CODE-FEEDBACK (QUEUE.md). This page is the public part: what merged, what is open, what comes next. Hand items and private notes stay out of this file.

## Merged: pull requests 200 to 275 (252 to 275 added on 2026-12-08)
- 200 to 215: seatbelt run refusal, provenance rehearsal, pre_push and pr_green, base must be main, confine hardening, the Muse route and PR queue design notes, the supervisor lessons as checks, the PR story check, providers in units.yaml.
- 216 to 217, 219: Kiro pause line, keep_ready and queue low design, the feedback channel between the guide and the builder (docs).
- 218: umwayi pr queue list and next, read only.
- 221: the budget pacing keys and a muse acceptance in units.yaml (nothing calls the gate yet).
- 222 and 223: the design note for showing stories in the GUI, and four story files (broker, sandbox settings, provenance, fuel gauge) with their test.
- 224 and 226: umwayi feedback inbox and ack, then a longer row limit.
- 225: tools/story_video, a video script and manifest row from a story file.
- 227: the draft state is part of the CI concurrency group (proved on GitHub by 228).
- 228, 229, 230, 234: docs: the report is not the end of the turn, a task tick, the bypass paths design note, the rules library correction.
- 231: umwayi pr queue next --check and lesson C21.
- 232: a planted-bypass test of six paths. On CI, five of the six tried paths were refused by the kernel; the network stays open (limit 344) and a call to a host on port 443 is not blocked.
- 233: umwayi stories list and export, read only.
- 235: the Stop hook adapter, off by default; the owner copies the example entry.
- 236 and 240: units.yaml goals section, budget status lines, and the heads up and stop gate (M4 c and d).
- 237: the planted-bypass test logs the layer that refused each path.
- 238: goal share caps, cap gate and the Nairobi day.
- 239 and 242: the PR story check derives the owner stop from changed files; ci_map keys on the module.
- 241: pr_green keeps the newest run of each check name.
- 243: a video line in units.yaml and a video gate (L9 part 1).
- 244: a design note for use per goal in the ledger (docs only).
- 245: the Muse route as pure functions, tested with fakes (M2 part 1). Nothing calls it yet, and no real Muse run has been made.
- 246: docs/bypass-paths.md, the known ways round each lock (J2 and J3, docs only).
- 247: docs/real-enforced-run.md, what a real enforced run needs on each machine (docs only).
- 248: tests list processes with ps where there is no /proc (tests only).
- 249: macOS Seatbelt behind a refusal. It stays off and CHECKED_ON_MAC stays False.
- 250: tools/pr_open.py and tools/pr_watch.py, to open and watch a pull request.
- 251: a design note for Claude Code sign-in under Seatbelt with an owner-made token (docs only). No token was made or read.
- 252: credits.yaml, a rounded credit reading and its date, shown in budget status.
- 253, 254, 258, 262: Muse through agents.py: the design note, Muse as a platform that can be checked and not started, agent run starts muse exec with a fake muse only, and the public mark, acceptance and stop line before a Muse run.
- 256: the token_env key of an agent (G-0059 build 2). Nothing passes the token yet.
- 257: OpenCode mutation tests name the whole anchor (tests only).
- 259, 260, 266 to 269, 272: docs: the A and B specs, per role guesses for free routes, the real Muse check, the untrusted Muse workspace, goal publish, Muse answer and usage line, GitHub access.
- 261 and 265: a free OpenCode route refuses a private repo; units.yaml carries the owner's public mark for the public repo.
- 263 and 264: ci_shards check-balance and rebalance; merge_main repairs the shard balance.
- 270, 271, 273: goal publish step 1 (the rules action goal_publish), goal root rules built from the repo rules.yaml, read from git HEAD.
- 274: goal publish step 2, the module that pushes a task branch. Built by umwayi-os goal G-0008; a person generated the derived files and merged.
- 275: goal publish step 3, the command umwayi goal publish. Built by umwayi-os goal G-0011; a person generated the derived files and merged.
- 255 was closed without a merge.

## Open
- 276: G-0059 build 3, the login check accepts the owner's measured token login, only for an agent that names token_env. It waits for the owner's merge word and a green node check (2026-12-08).

## Next, in order
1. G-0059 build 4: the start on the Mac passes the named token variable. Then token test two.
2. The first real run on the Mac with the rules holding: Claude Code, then OpenCode, then Muse, one at a time, each on video.
3. Findings from the self-built goals: the guide check logs its reason, a rerun shows the remaining budget, an expired plan shows as expired, a workdir that survives a restart.
4. Design notes: the run record format, many projects and sessions, the fix loop and the grill.

## State of the claims
Cooperative today. REAL_ENFORCED_RUN_DONE is False and CHECKED_ON_MAC is False. Nothing is claimed for the Mac runs until one is recorded and the owner signs it off. The CI test of 232 is a test, not a real run.
