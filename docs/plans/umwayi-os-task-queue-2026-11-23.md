# umwayi-os task queue additions, 2026-11-23

Adds to `umwayi-os-task-queue-2026-11-16.md`. Where the files disagree, this one wins. The Claude Code round files are working copies of the build part and live in the project, not here.

## Timelines

Timelines are guidelines. That means work can be done earlier than dated, because coding is moving faster. No date is dropped. The Devpost cut-off (Dec 4, 14:00 Pacific), the Nov 29 to Dec 2 freeze and the Dec 3 submit stay as the targets. The honesty rule and the owner stops are unchanged.

## State

- Merged and reviewed: umwayi-os PRs 159 to 181. Main has W78 steps 1A, 1B, 2 and 3, the guidance items, W9.13 OpenCode as a goal helper (tested with a fake only), the default timeout of 60 minutes, the guard count fix and the honesty pass.
- Open: 182 (W41 B1, Claude Code sandbox settings), 183 (W41 C2, unchecked tool calls), 184 (W49 provenance record, no signing, no key). All three stop for the owner.
- Not built: W41 B2 on Linux, W49 and W50 sign and verify, W9.16, W41 B2 on macOS.
- Nothing is confined yet. Every document says: cooperative today, enforced where built.

## The essay "The Kernel and Policy"

It does not disprove umwayi-os. It never mentions agents. A council of three models agreed. Its test (what happens when a framework meets the real interface) points at three weak spots:

1. A run where the gate was never consulted looks clean in the logbook.
2. The planted faults test the rule logic, not the adapters against real agent behavior.
3. One owner is the only reviewer, and the hash chain has no outside anchor.

## New tasks

| ID | Task | Stops for the owner |
| --- | --- | --- |
| N1 | Limits before the name: README first screen says cooperative today, enforced where built, not a kernel, not a sandbox, with the KNOWN-LIMITS link. Fix the stale line that says goal orchestration is not built. Docs only. | no |
| N2 | Adapter failure tests with fake agents: hook never fires, payload changes shape, malformed or empty gate answer, gate unreachable. Each fails closed and shows in the logbook. | only if gate text or a guard list changes |
| N3 | A silent run is a failure: files changed with zero gate decisions goes to needs owner with the cause word `gate_silent`. | yes |
| N4 | The task card Mode line says "enforcement: enforced" with no cooperative note. Add the note. | yes |
| N5 | Design note: a record that the owner reviewed the logbook, an outside anchor for the chain head, an optional second reviewer. No key is made or read. Docs only. | no |
| N6 | Owner: run each real agent at its newest version against the gate and check the hooks still fire. | owner |
| N7 | Owner: run the essay question through his own board and council. | owner |

## Order

1. Finish round 5: review and merge 182, 183, 184.
2. N1, then N2, N3, N4.
3. W41 B2 on Linux, split into 5a (the broker alone) and 5b (Landlock), after the owner says yes.
4. W49 and W50 sign and verify (needs the owner's signing key), W9.16, W41 B2 on macOS (needs the owner's Mac).
5. N5 when docs capacity allows.
6. The remaining promoted items of the Nov 16 file: W42, W43, W48 build, W61, W62, W63, W65 are designed only; W9.12, W9.14, W9.15 and the PR template headings are not started.

## Waiting for the owner

Each has a recommendation in the project doc. The owner decides: the Task 5 split (yes), `umwayi check` printing the Allowed next step (yes, additive), the other open questions of the broker note, the date of the third socket exception approval, OpenCode Yes rules by hand and the first real OpenCode goal, a larger real Claude Code goal under the scrubbed environment, N6, N7, and ticking task 10.51.

## Update 2026-11-23 16:30 (hub zip v13)

- State: umwayi-os PRs 183 to 193 are merged (see D-88 in queue.md). No PR is open. The next Claude Code prompt is not sent yet.
- Order of the next prompt: fixes F1 to F4 and the Seatbelt check first, then PR stories and videos (N10), CI load (N9), supervisor lessons as checks (N8), then the Muse route M0 to M7 (N11).
- Muse route changed twice today: CLI and the owner's free credits first, no plan and no payment (D-90). The data use of free credits is the cost: public umwayi-os work only.
- Budget governor (M4): keeps a user inside each provider's limit, paces the allowance, warns at 50, 20 and 10 percent left, stops new runs on free credits at 5 percent left, and gives a long goal a share with daily, weekly and monthly caps (D-91).
- Waiting for the owner: accept the free credits for public work (recommended yes), the 5 percent stop (yes), a go for revoking the leaked hub git remote token and for pushing the hub (recommended today), the owner-stop merge words, tick 10.51 after Claude Code's real check, the demo URL decision, the Devpost submit on Dec 3.
- Everything else (Seatbelt check, Muse install and real check, OpenCode real check, W40 first enforced run) is assigned to Claude Code or Claude in Chrome, with the owner giving permissions.
