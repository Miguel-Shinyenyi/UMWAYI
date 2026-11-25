# umwayi-os queue, 2026-11-24 (public copy)

The guide keeps the full queue in the video pack folder CLAUDE-CODE-FEEDBACK (QUEUE.md). This page is the public part: what merged, what is open, what comes next. Hand items and private notes stay out of this file.

## Merged: pull requests 200 to 251 (235 to 251 added on 2026-11-25)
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

## Open
- Nothing open at the time of writing (2026-11-25 14:30).

## Next, in order
1. Done: the docs note on a real enforced run, macOS Seatbelt behind a refusal, the sign-in design note. Next: the first real enforced run. 2. The first real enforced run on Claude Code, then OpenCode, then Muse after M2 part 2 (owner decision 2026-11-25: no wait for 2027; dates are guidelines). 3. M2 part 2, the start through agents.py with a fake script (owner stop). 4. L9 part 2, L10, J2, J3, K2, the rest of M4. 5. The browser GUI layer (U1 step 4) and the base rules library (D-54). 6. Projects A and B before the Kiroween submit, with Kiro doing the real work and every test run recorded on video.

## State of the claims
Cooperative today, enforced where built. REAL_ENFORCED_RUN_DONE is False. The CI test of 232 is a test, not a real enforced run. Concept videos 17 to 20 are rendered and not posted.
