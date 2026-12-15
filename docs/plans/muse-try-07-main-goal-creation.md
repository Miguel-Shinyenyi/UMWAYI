# Muse try 7: the module "main goal creation", built whole

Written 2026-12-15 by Claude Code from the owner's words of that day. It is a plan. Nothing here is built or queued yet.

The owner's words: "plan for muse try 7 to build the next module entirely, main goal creation and its sub goals and if needed sub goals under the sub goals like recursive related folders, so that the goals come from the panel which has context of the code, the dialog is to ensure building or rebuilding while maintaining integrity, the goal is vetted early so there is little or no conflict when shadow mode takes it on and the little conflicts become manageable for shadow mode to solve".

This file replaces the task lists of goals 1.1 to 1.8 in `docs/plans/umwayi-os-modules.md`. That file keeps the module order and modules 2 and 3.

## The aim in one paragraph

Today a helper reads a queue row and writes a plan with little view of the code. The panel sees the plan late, at the vote, and refuses most of them. On the morning of 2026-12-15 the plan lane made 11 plans in an hour: 2 reached a build, 8 were refused or stopped, 1 was a repeat of work already merged. Try 7 moves the judgement to the front. The panel, holding a map of the code, makes a tree of goals. Each goal is vetted before it is queued. Shadow mode then receives goals that fit one pull request, name their files, carry their checks, and do not overlap each other.

## Built for any project, tested on umwayi-os

umwayi-os exists to build other people's projects. The main goal says so. The self build is only the test bed: it is how we find out whether the building works and how efficient it is. So this module is built for any project, and no step may depend on umwayi-os being the project.

The rules every step follows:

1. Every function takes the project's root. Nothing reads a path, a file name, a module name or a list that belongs to umwayi-os.
2. What differs between projects comes from that project's own files: its main goal file, its rules, its checks, its language.
3. Every step's tests run twice: on a small planted project that is not umwayi-os and is not Python (a web front with a database is the fixture), and on umwayi-os. A step that passes only on umwayi-os is not done.
4. One test reads the module's code and fails if it holds a path of umwayi-os.
5. The examples in this file that name umwayi-os are examples. A new project's first talk makes its own tree, its own register of proven systems and its own modules.

## What it copies from systems that already work

| System | What it does | What try 7 takes |
|---|---|---|
| The Linux MAINTAINERS file, and OWNERS files in folders | Every path belongs to a named area | A code map: every file belongs to one area, read from the folders |
| A work breakdown structure | A large aim is split until each leaf is one piece of work | The goal tree: split until a leaf fits one pull request |
| Networking, operating systems, databases | Each solved one hard problem with a mechanism that is now standard | A register: for each area of the project, the proven mechanism and the gap to it |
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

Each step is one commit, with its own tests in `tests/test_muse_try_07.py`. Twenty four steps: two of groundwork, nineteen of the module, and three for the first other project. The order is build order: each part stands on the one before.

### Part 0: groundwork, before the module

These come first so the module stands on clean ground. Each is a commit.

**Step 0.1. The shadow mode gaps that wait.** Six queue rows found while try 6 was built: Q-0592 (a failed task whose pull request merged is not always recorded), Q-0599 (the tester never rotates), Q-0602 (a story is checked for overclaim words before publish), Q-0603 (a corrected pull request text starts no CI run), Q-0615 (a refused pull request whose goal budget is spent holds the slot), Q-0623 (the same work planned twice). Fixes to try 6 itself are not part of try 7: the owner, 2026-12-15, "any fixes to muse try 6, will not be pushed to 7, you will handle them directly, let 7 focus on its own current assigned tasks". Claude Code handles those directly, in try 6 or in a pull request of its own. Check: one test per row that fails without the change.

**Step 0.2. Remove what limits the code to umwayi-os.** The owner's words, 2026-12-15: "make the limitation changes in muse try 7". An audit by code first, then the changes. On 2026-12-15, 23 Python files under `umwayi/`, `deploy/` and `tools/` name umwayi-os, its goal root or its repository. Some are right (a comment, a default the project's file overrides). Some are limits, for example the pull request header that points at umwayi-os's own logo, the source repository names fixed in `umwayi/guidance.py`, and the git identity in `deploy/container.py`. The step:

1. A scan lists every place the code names umwayi-os, a path under it, its repository, or assumes Python or its folder layout. Each place is marked: a limit, or fine and why.
2. Every limit in the path a project takes from a main goal to a merged pull request is removed: the value moves to the project's own files, with today's value as what umwayi-os's own files say.
3. A limit outside that path is listed in the known limits with its file, and becomes a row.
4. Guarded files and files only the owner changes are not edited. A limit found in one is reported to the owner with the exact change.

Check: the planted project (not umwayi-os, not Python) goes from a queue row to a published pull request in a test, with fake helpers and a fake GitHub, and no text of that pull request names umwayi-os. The scan of step 1 then finds no limit left in that path.

### Part A: the panel gets context of the code

**Step 1. The code map.** Deterministic code, no helper. It walks the project's repository and writes one record: folder, area name, files of every language, size, the tests that cover each file, and a mark on every file only the owner changes and every guarded file. Nothing in it is read from umwayi-os's own lists. The protected files come from the project's own rules file. The tests that cover a file come from a ladder that works on any project: the project's own map of tests when it has one, else the test files that import or name the file, else the tests of the same folder, else "no test found", which is itself a finding for step 8. A command shows the map. Check: on a planted project in another language, with no map of tests, every tracked file is listed exactly once and each has tests or "no test found"; on umwayi-os, the file the project's rules mark as guarded is marked.

**Step 2. The slice.** A function gives the part of the map for a set of folders, cut to a size limit, as the text a judge reads. Check: a slice never passes the context limit that refused G-0225 (417 KB), and says what it left out.

### Part B: the goal tree

**Step 3. The record.** One file in the goal root holds the tree. A node has: an id such as `1.2.3`, a title, an aim, the area it claims (folders or files), its checks, the nodes it depends on, its parent, and a state. The states: draft, vetted, queued, building, done, back for vetting. The shape is validated on every read. Caps: depth 4, children per node 7. Check: a bad shape is refused with one fixed line; a child that claims a file outside its parent's area is refused.

**Step 4. The current module, strictly.** Finish what try 6, step 3 began. A `main-goal.md` with no current module, or one that is not a module of the file, is refused with one fixed line. The root of the tree is the current module. Check: a planted answer for another module adds no node.

### Part C: the self-build questions

This part is the engine of the module. It runs for any project umwayi-os builds, umwayi-os itself included, from that project's own root, main goal file and code map. It is what makes a project keep building itself after the first talk.

The owner's words, 2026-12-15: "the panel asks are we there yet what else needs to be added, what will make the current system flawless like current networking systems operating systems databases etc".

**Step 5. Are we there yet.** Asked when the tree has no leaf left to queue, and after every module's last leaf merges. Each line under "Where this ends" in the main goal file is one row. For each row the panel says yes, partly or no, and must point at proof in the project: a file, a test, a command and its output. A yes with no proof counts as no. The result is one record: the lines met, the lines not met, and the proof. Check: a planted yes with no file named is recorded as no; a main goal whose every line is met with proof adds no node and says so in one line.

**Step 6. What else needs to be added.** For each line not met, and for the current module, the panel proposes goals that close the gap. The answers are goals, not small tasks. Each has an area, checks, and "clear: yes or no" with the open question. Check: an answer with "clear: no" adds no node and lands in the open questions file; an answer for another module adds nothing.

**Step 7. What would make it flawless: copy systems that already are.** This is its own question with its own record, not a line inside another prompt. For each area of the code map, the panel names the proven system that solves the same problem, the exact mechanism it uses, what the project does today, and the gap. One row per area in a kept register:

| Field | Example, from umwayi-os as the project |
|---|---|
| Area | The driver's lanes and locks |
| The problem | Several workers, one shared resource |
| The proven system | An operating system scheduler and its run queue |
| Its mechanism | A queue per resource, a time slice, a worker that starves is moved up |
| What we do today | One open pull request; a stuck one holds the slot |
| The gap, as a goal | A stuck holder gives up the slot after a bound, and takes it back in turn |

The fields the panel draws from are fixed in code, so no field is skipped: networking (acknowledge, retry with backoff, timeouts, flow control), operating systems (scheduling, process supervision, isolation, signals), databases (write ahead log, transactions, recovery after a crash, constraints), version control and merge queues, build systems and package managers. A project of another kind gets the fields that fit it, chosen in the talk. The panel answers from its own knowledge. Each gap becomes a proposed goal for step 6's path. A row is asked again only when the area's code changed. Check: every area of the map has a row or a stated reason for none; a row without a named mechanism is refused; an area whose files did not change is not asked twice.

**Step 8. Evidence of what is not flawless.** The questions do not run on opinion alone. Code gathers, per area, what went wrong since the last ask: pull requests refused and why, waits for the owner, fix tries, conflicts, tasks the system gave up on, and the findings of the scan of try 6, step 15. That list goes to the panel with steps 6 and 7, so "what would make this flawless" starts from the failures the project really had. One record per ask, keyed on the hash of the main goal file, the tree and the evidence, so the same question is not asked twice. A bound on asks per day stays. Check: a planted week of records gives the area with the most refusals first; the same state asks nothing new.

### Part D: from answers to a tree

**Step 9. Splitting, as deep as needed.** A node is too large when it claims more files, or more areas, than one pull request can hold (the limits come from the plan size rule that exists). The panel splits it into children. Each child gets the slice of the map for its own area only, so the context shrinks as the tree deepens. Splitting stops when a leaf fits. A leaf is one goal for shadow mode. Check: a node of three areas becomes children of one area each; at depth 4 a node that still does not fit goes to the open questions file, not to the queue.

**Step 10. The panel judges each node.** One vote per node, with the judges rule and the vote record of a pull request. Two accepts keep the node. Anything else drops it and keeps the reason. A dropped node is not voted on again for the same text. Check: a reject adds no node and spends no second vote.

### Part E: vetted early

**Step 11. The deterministic vet.** Before any judge is asked, code checks a leaf. Each failure is one fixed word.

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

**Step 12. Integrity on a rebuild.** A leaf that changes code that exists must name what keeps holding. From the code map, the test modules that cover its files are attached as checks that must stay green, and no older test file may change unless the leaf says which and why. Check: on the planted project, a leaf on a file that has tests carries those tests, and the builder's prompt lists them; a leaf on a file with no test found must add one.

**Step 13. The conflict forecast and the order.** From the areas and the "depends on" lines, code orders the leaves. Leaves with no file in common may run side by side. Leaves that share a file run one after the other, each cut from the one before. The order is the order of the queue. Check: three leaves, two sharing a file, give one pair in order and one free leaf; a cycle is refused.

### Part F: the dialog

**Step 14. The talk.** The terminal talk that exists is extended. The owner states an idea or a change. The panel answers with: can it be built, which existing systems it resembles, what it would rebuild, what must keep holding, and the proposed tree. The owner changes it or types `agree`. Rounds are capped. The open questions file is raised here, never queued. Check: a talk with planted helpers ends in a vetted tree after `agree`, and in no change without it.

**Step 15. The main goal file on agreement.** On `agree`, a dated part is added to `main-goal.md`. The owner's text is never rewritten. One logbook entry, with the hash before and after. Check: the file before the dated part is byte equal.

**Step 16. A later conversation.** A new talk on a tree that exists changes only the nodes it names. A changed node goes back for vetting. A node that is building is not pulled; the change waits for it. Check: a change to one leaf leaves its siblings' states alone.

### Part G: the hand-over to shadow mode

**Step 17. Drawing to the queue.** Only vetted leaves of the current module are queued, in the forecast order. The row carries the node id. The plan lane plans from the node: the node's area is the limit of the plan's files, and its checks are the plan's checks. Check: a plan that names a file outside the node's area is refused before the panel sees it.

**Step 18. What shadow mode sends back.** A merged pull request marks its leaf done. A parent is done when its children are. A leaf whose pull request is refused twice, or conflicts, goes back to the tree for vetting with the reason, in place of more fix tries on a goal that was wrong. When the last leaf of the tree is done, step 5 runs again: are we there yet. That closes the loop, and it is how a project keeps building itself. Check: a second reject moves the leaf back and frees the slot. The merge of the last leaf starts one new ask.

**Step 19. The view.** A command shows the tree with states, and the driver's status line says how many leaves are vetted, queued, building and done. The record is the one the mind map of module 3 will read. Check: the output for a planted tree matches a kept file.

### Part H: the first other project

The owner, 2026-12-15: "I pick the open agentic web challenge one as the first project and umwayi-os should create the repo itself using the gh access".

The project is the Open Agentic Web Challenge, decision D-108 in the hub's `queue.md` (2026-12-10): a new public repository, built by umwayi-os, with its mistakes fed back as tasks. The owner is registered. The event ends 2027-01-11 08:00 PT.

**Step 20. Start a project.** One command starts a project from nothing. umwayi-os does every part itself:

1. It creates the repository with the GitHub command line access the machine already has: public, with an open source licence and a first commit. The name and the licence are agreed in the talk before anything is created.
2. It makes the project's goal root, with the files a project needs: the main goal file from the talk, the rules, the queue, the budgets.
3. It adds the first CI workflow to the new repository, so the first pull request has a check to pass.
4. It adds the project to the driver's list of projects, off until the owner turns it on.
5. It writes one logbook entry per part, so a start that stops halfway goes on from where it stopped and never creates a second repository.

What the command never does: create a private or paid repository, delete or rename a repository, write a secret into one, or submit anything to an event. It creates only after `agree` in the talk, once per agreement. Check: with a fake GitHub, a start creates one public repository and one root; a second run creates nothing; a start that fails at part 3 goes on at part 3; a request for a private repository is refused with one fixed line.

**Step 21. The challenge as the first main goal.** The first talk for this project starts from the event's own rules: what must be built, what is judged, what is not allowed, the dates. The rules file is `projects/open-agentic-web-challenge.md` in the hub (read from the event's pages on 2026-12-15), copied into the project's root, since the helpers' web tools stay off. The specification repository the event names is read into the root the same way. The panel answers with what can be built in the time, the proven systems it would copy, and the tree. The dates of the event go into the main goal file, and the "are we there yet" of step 5 measures against the rules and the time left. Check: a talk with a planted rules file ends in a tree whose root names the event's end date, and a leaf that breaks a planted rule is refused by the vet.

**Step 22. What the project teaches comes back.** Every wait, refusal and hand repair on this project is written as a row in the queue of umwayi-os, marked with the project it came from. This is the point of the exercise: the project tests the building, and umwayi-os is repaired from what it finds. Check: a planted wait on the project adds one row to the umwayi-os queue and no second row for the same cause.

What stays with the owner on this project: the registration, any account or key the event needs, the video, and the submission itself.

## How we will know it worked

Measured on real runs after the merge, against the morning of 2026-12-15.

| Measure | Today | Aim |
|---|---|---|
| Plans that reach a build | 2 of 11 | Most leaves drawn from a vetted tree |
| Plans that repeat merged work | 1 seen | None |
| Pull requests refused for scope | Several each day | Rare, and each names a file |
| Pull requests that conflict with main | 444, G-0187 T-02 | Only between leaves the forecast ordered |
| Pull requests merged with nobody stepping in | 3 of 6 | To be counted honestly, not promised |
| The same measures on a project that is not umwayi-os | Not measured | Counted from its first tree |

## What must be true before try 7 starts

1. Try 6 is merged and has been tested in real runs. The owner's rule of 2026-12-15.
2. The line under "Current module" in `main-goal.md` says "Main goal creation". That file is the owner's. Try 6, step 3 plans only rows of the current module, so the loop will not take this work while the line says "Shadow mode".
3. The shadow mode gaps already found have a home: step 0.1.

## How it is built

As try 6 was: Muse Code builds each step from a brief in its own worktree, Claude Code reviews every diff, sends a step back when it is wrong, and combines the commits on one branch. One pull request, "Muse 7 of 10", with the full suite run once by CI. Each brief names the guard tests of the files it touches, so the mistake of try 6 is not repeated.

Not built by try 7: the chat in the interface (module 3), accounts and sign-in (module 2), and any search of the web by the panel. Step 20 takes the one part of module 2 the first project needs: starting a project.

## Decisions this plan builds on

The owner has not ruled on the first three. The plan uses the line given unless the owner says otherwise before the step is built.

1. **The shadow mode gaps** are the first commits of try 7 (step 0.1), so no pull request is spent on them alone.
2. **Who writes the main goal file.** Only the owner's `agree` in the talk adds the dated part, as the talk does today. The panel alone never writes it. With nobody present, its proposal waits in a file.
3. **Proven systems.** The panel answers from its own knowledge. Nothing is sent outside the repository, and the helpers' web tools stay off.
4. **Other projects.** The owner, 2026-12-15: the first is the Open Agentic Web Challenge (Part H), and umwayi-os creates its repository itself. Others follow from the owner. The planted project of the tests stays as the fixture.

## Ready to start when

1. Try 6 is merged.
2. Try 6 has been tested in real runs, and what the runs found is fixed by Claude Code directly, not here.
3. The owner has moved the line under "Current module".

4. For Part H: the rules file exists (`projects/open-agentic-web-challenge.md`). The owner says what the site is about and names the repository and the licence in the talk.

The time matters. The event ends 2027-01-11 08:00 PT. Try 6 must be tested and try 7 built and merged with weeks left for the project itself, so try 7 should start within days of the try 6 merge.

Then the briefs are written, one per step, each naming the guard tests of the files it touches and the planted project it must pass on.
