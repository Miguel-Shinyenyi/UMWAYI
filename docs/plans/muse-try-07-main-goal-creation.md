# Muse try 7: the module "main goal creation", built whole

Written 2026-12-15 by Claude Code from the owner's words of that day. It is a plan. Nothing here is built or queued yet.

The owner's words: "plan for muse try 7 to build the next module entirely, main goal creation and its sub goals and if needed sub goals under the sub goals like recursive related folders, so that the goals come from the panel which has context of the code, the dialog is to ensure building or rebuilding while maintaining integrity, the goal is vetted early so there is little or no conflict when shadow mode takes it on and the little conflicts become manageable for shadow mode to solve".

This file replaces the task lists of goals 1.1 to 1.8 in `docs/plans/umwayi-os-modules.md`. That file keeps the module order and modules 2 and 3.

## The aim in one paragraph

Today a helper reads a queue row and writes a plan with little view of the code. The panel sees the plan late, at the vote, and refuses most of them. On the morning of 2026-12-15 the plan lane made 11 plans in an hour: 2 reached a build, 8 were refused or stopped, 1 was a repeat of work already merged. Try 7 moves the judgement to the front. The panel, holding a map of the code, makes a tree of goals. Each goal is vetted before it is queued. Shadow mode then receives goals that fit one pull request, name their files, carry their checks, and do not overlap each other.

## What it copies from systems that already work

| System | What it does | What try 7 takes |
|---|---|---|
| The Linux MAINTAINERS file, and OWNERS files in folders | Every path belongs to a named area | A code map: every file belongs to one area, read from the folders |
| A work breakdown structure | A large aim is split until each leaf is one piece of work | The goal tree: split until a leaf fits one pull request |
| Design review before code (an RFC) | The idea is argued before it is built | The dialog and the panel vote happen on the goal, not on the finished code |
| A merge queue | Changes that touch the same files are ordered, the rest run side by side | A conflict forecast from the files each leaf claims |
| A build graph | Work runs in dependency order | Leaves are queued in the order of what depends on what |

## What exists today

Read from the code on 2026-12-15, on the try 6 branch.

- `deploy/maingoal.py` reads `main-goal.md`, asks one guide "are we there" when fewer than 2 plannable rows are open, and adds at most 5 task rows. A terminal talk writes the file when the owner types `agree`.
- Try 6, step 3 reads the current module from the heading "Current module" of `main-goal.md` and plans only rows of that module.
- Try 6, step 10 gives the judges the list of open goals, and a scope reject must name a file.
- Try 6, step 18 lets a goal of several tasks become one pull request.
- Try 6, step 15 scans the tree for unused and deprecated code.
- There is no map of the code, no goal tree, and no vetting before the queue.

## The parts

Each step is one commit, with its own tests in `tests/test_muse_try_07.py`. The order is build order: each part stands on the one before.

### Part A: the panel gets context of the code

**Step 1. The code map.** Deterministic code, no helper. It walks the repository and writes one record: folder, area name, files, size, the test modules that cover each file (from the CI map that exists), and a mark on every file only the owner changes and every guarded module. A command shows it. Check: the map of the real tree lists every tracked Python file exactly once, and marks `umwayi/goalgit.py` as guarded.

**Step 2. The slice.** A function gives the part of the map for a set of folders, cut to a size limit, as the text a judge reads. Check: a slice never passes the context limit that refused G-0225 (417 KB), and says what it left out.

### Part B: the goal tree

**Step 3. The record.** One file in the goal root holds the tree. A node has: an id such as `1.2.3`, a title, an aim, the area it claims (folders or files), its checks, the nodes it depends on, its parent, and a state. The states: draft, vetted, queued, building, done, back for vetting. The shape is validated on every read. Caps: depth 4, children per node 7. Check: a bad shape is refused with one fixed line; a child that claims a file outside its parent's area is refused.

**Step 4. The current module, strictly.** Finish what try 6, step 3 began. A `main-goal.md` with no current module, or one that is not a module of the file, is refused with one fixed line. The root of the tree is the current module. Check: a planted answer for another module adds no node.

**Step 5. The three questions.** When the tree has no leaf left to queue, the panel is asked in order: are we there yet; what can be added that satisfies the main goal or gets closer to it; which efficient systems that exist today can we copy. Each helper gets the main goal file whole and the slice of the map for the current module. The answers are goals, not small tasks. Each has an area, checks, and "clear: yes or no" with the open question. One record per ask, keyed on the hash of the main goal file and the tree, so the same question is not asked twice. Check: an answer with "clear: no" adds no node and lands in the open questions file.

**Step 6. Splitting, as deep as needed.** A node is too large when it claims more files, or more areas, than one pull request can hold (the limits come from the plan size rule that exists). The panel splits it into children. Each child gets the slice of the map for its own area only, so the context shrinks as the tree deepens. Splitting stops when a leaf fits. A leaf is one goal for shadow mode. Check: a node of three areas becomes children of one area each; at depth 4 a node that still does not fit goes to the open questions file, not to the queue.

**Step 7. The panel judges each node.** One vote per node, with the judges rule and the vote record of a pull request. Two accepts keep the node. Anything else drops it and keeps the reason. A dropped node is not voted on again for the same text. Check: a reject adds no node and spends no second vote.

### Part C: vetted early

**Step 8. The deterministic vet.** Before any judge is asked, code checks a leaf. Each failure is one fixed word.

| Check | Why |
|---|---|
| Every claimed file exists, or is declared new | A plan that names a missing file is refused today, late |
| No claimed file is one only the owner changes | Today this ends in a wait for the owner |
| A claimed guarded module is flagged, with its guard tests attached | Try 6 broke seven guard tests that way |
| No file is claimed by two leaves unless one depends on the other | Two pull requests on one file conflict |
| No overlap with an open goal or one merged in the last days | G-0223 and G-0228 planned the same work twice |
| Every check is a command that runs | A check that cannot run cannot fail |
| The leaf fits the plan size and context limits | G-0225 was refused for size after planning |

Check: one planted leaf per row is refused with that row's word and never reaches a judge.

**Step 9. Integrity on a rebuild.** A leaf that changes code that exists must name what keeps holding. From the code map, the test modules that cover its files are attached as checks that must stay green, and no older test file may change unless the leaf says which and why. Check: a leaf on `umwayi/goalrun.py` carries the modules that cover it; the builder's prompt lists them.

**Step 10. The conflict forecast and the order.** From the areas and the "depends on" lines, code orders the leaves. Leaves with no file in common may run side by side. Leaves that share a file run one after the other, each cut from the one before. The order is the order of the queue. Check: three leaves, two sharing a file, give one pair in order and one free leaf; a cycle is refused.

### Part D: the dialog

**Step 11. The talk.** The terminal talk that exists is extended. The owner states an idea or a change. The panel answers with: can it be built, which existing systems it resembles, what it would rebuild, what must keep holding, and the proposed tree. The owner changes it or types `agree`. Rounds are capped. The open questions file is raised here, never queued. Check: a talk with planted helpers ends in a vetted tree after `agree`, and in no change without it.

**Step 12. The main goal file on agreement.** On `agree`, a dated part is added to `main-goal.md`. The owner's text is never rewritten. One logbook entry, with the hash before and after. Check: the file before the dated part is byte equal.

**Step 13. A later conversation.** A new talk on a tree that exists changes only the nodes it names. A changed node goes back for vetting. A node that is building is not pulled; the change waits for it. Check: a change to one leaf leaves its siblings' states alone.

### Part E: the hand-over to shadow mode

**Step 14. Drawing to the queue.** Only vetted leaves of the current module are queued, in the forecast order. The row carries the node id. The plan lane plans from the node: the node's area is the limit of the plan's files, and its checks are the plan's checks. Check: a plan that names a file outside the node's area is refused before the panel sees it.

**Step 15. What shadow mode sends back.** A merged pull request marks its leaf done. A parent is done when its children are. A leaf whose pull request is refused twice, or conflicts, goes back to the tree for vetting with the reason, in place of more fix tries on a goal that was wrong. Check: a second reject moves the leaf back and frees the slot.

**Step 16. The view.** A command shows the tree with states, and the driver's status line says how many leaves are vetted, queued, building and done. The record is the one the mind map of module 3 will read. Check: the output for a planted tree matches a kept file.

## How we will know it worked

Measured on real runs after the merge, against the morning of 2026-12-15.

| Measure | Today | Aim |
|---|---|---|
| Plans that reach a build | 2 of 11 | Most leaves drawn from a vetted tree |
| Plans that repeat merged work | 1 seen | None |
| Pull requests refused for scope | Several each day | Rare, and each names a file |
| Pull requests that conflict with main | 444, G-0187 T-02 | Only between leaves the forecast ordered |
| Pull requests merged with nobody stepping in | 3 of 6 | To be counted honestly, not promised |

## What must be true before try 7 starts

1. Try 6 is merged and has been tested in real runs. The owner's rule of 2026-12-15.
2. The line under "Current module" in `main-goal.md` says "Main goal creation". That file is the owner's. Try 6, step 3 plans only rows of the current module, so the loop will not take this work while the line says "Shadow mode".
3. The shadow mode gaps already found have a home. See the first open question.

## How it is built

As try 6 was: Muse Code builds each step from a brief in its own worktree, Claude Code reviews every diff, sends a step back when it is wrong, and combines the commits on one branch. One pull request, "Muse 7 of 10", with the full suite run once by CI. Each brief names the guard tests of the files it touches, so the mistake of try 6 is not repeated.

Not built by try 7: the chat in the interface (module 3), accounts (module 2), and any search of the web by the panel.

## Open questions for the owner

1. **The shadow mode gaps.** Six rows wait: Q-0592, Q-0599, Q-0602, Q-0603, Q-0615, Q-0623. Recommended: they are the first commits of try 7, before step 1, so no pull request is spent on them alone. Step 8 already closes Q-0623.
2. **Who writes `main-goal.md`.** Recommended: only the owner's `agree` in the talk writes the dated part, as the talk does today. The panel alone never writes it. When the panel agrees with nobody present, its proposal waits in a file.
3. **Existing systems.** Recommended: the panel compares from its own knowledge only. Nothing is sent outside the repository.
4. **The first tree.** Recommended: the first real use of the talk is this module's own remaining work, then module 2, so the tree is proven on umwayi-os before another project uses it.
