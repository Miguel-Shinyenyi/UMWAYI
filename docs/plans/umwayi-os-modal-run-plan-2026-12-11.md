READ FIRST: DESIGN REMINDER FROM THE OWNER (chat, 2026-12-11, added by the builder)
Before designing any task of G-0256, consider how a Linux operating system handles concurrency, users, resource management and file management; how databases are built on top of that and how databases themselves work; how networking works (how TCP works); and so on. The owner wants these concepts emulated.

How to use it (builder's suggestion, not the owner's words): each design note and PR says which of these it copies, or why none fits. These are starting points, not the limit.
- Processes and scheduling: an id for every run, states, signals, a supervisor that reaps what died, fair turns so nothing starves.
- Concurrency: reader and writer locks, one lock order so nothing deadlocks, locks the kernel frees when a holder dies, check and write as one step.
- Users and permissions: least privilege, each project its own user and home (T-02), no child reads another.
- Resources: quotas and limits per user and per run (as cgroups do), spend reserved before use.
- Files: write a new file then rename over the old one, flush what must survive, never rewrite history in place.
- Databases: a write-ahead log and recovery from it, transactions that happen whole or not at all, isolation between writers, optimistic checks (retry when the base moved), constraints that refuse bad data.
- Networking, as TCP does it: sequence numbers, acknowledge, retry with backoff, detect duplicates so a retry is safe, flow control so a slow part slows its sender, timeouts that tell dead from slow.

UMWAYI-OS ON MODAL: ONE GOAL, ONE PR, EACH TASK A COMMIT (PLAN, VERSION 2)
Written 2026-12-11 13:55 Nairobi by the guide. Version 1 (13:40) planned a free form Fable run outside the process. The owner said no (13:20 chat): stay inside the normal process, turn the tasks that now each make a PR into commits of one larger PR. This version does that. Nothing built, nothing sent. Estimates are guesses, plus or minus 50 percent.

VERSION 3 CHANGES (owner chat, 2026-12-11 13:44; these replace anything below that disagrees)
1. Projects as OS users. In place of "one root per project", use the Linux user tree. One admin user (self) owns the umwayi-os self build. A project is an OS user with its own home and its own umwayi root inside it (an umwayi-os instance under the umwayi-os instance). The tool itself is installed once, read only, at a pinned merged main commit (/opt/umwayi-os); each user has their own project clone and root. Child roots sit in the user's home, outside the parent repo, so the parent git never sees a repo inside a repo. The admin user can read all homes (root can); no child can read another child or the admin. A project user runs under its own flock, so no lock scope change is needed and the locks do not limit it.
   What is unknown and T-01 must test on Modal: useradd and chown inside the container, whether a Modal Volume keeps ownership and modes, whether flock works on a Volume (if not, the working tree lives on container disk and the volume holds committed snapshots), and the tool version bump rule (owner approved).
   What the user tree does not give: separate CPU or spend. Spend stays with the budget governor per project.
2. Logging failures. Already built in part: the logbook, the why file (PR 355, mode 0600) and the cause in the fix prompt. Add: a usage limit pause is logged as its own event with the time, so a restart or a fix knows why it stopped.
3. Usage limit. The owner believes Claude Code waits and continues. I could not confirm that for the headless runs umwayi uses; open feature requests for a wait flag and auto resume suggest it does not. The builder must test what a helper prints and exits with at the limit. Until known, treat a usage exit as a pause and not a failed try.
4. Locks. Not part of this goal. Existing lock tasks finish first.
5. Order. All running and building tasks finish first. Then the Modal run covers a chunk of the live queue fast. The builder lists the open queue rows (I cannot see the live queue; the local copy is from 15 Nov) and marks which ones fall in the Modal chunk. Tasks T-01 to T-09 are the minimum; queue rows that fit the same files join as extra tasks.

OWNER WORDS
Do not go outside the current process. Have most of the Modal work in a single PR. Turn the current tasks that form PRs into commits in a larger PR. Keep working as before. Goal: deploy umwayi-os on Modal and run independent projects independently (the slow self build from errors, and hackathon projects), notify the owner only when needed or when work is done. Two Fable resets before Sunday.

WHAT THE NORMAL PROCESS GIVES US ALREADY (read from origin/main 566953f, docs/goals.md)
- A goal is a queue row with tasks. Each task has its own worktree, a builder, a tester, a guide check, its own tests, then publish, a draft PR, the fix loop (3 failed tries stop it), the conflict step and the repair try.
- Stacked tasks (G-0037): task N starts when every earlier task is merged or in review. Its base is the branch tip of the latest earlier task. So the task branches of one goal already form a straight line of commits.
- Today each task still gets its own branch and its own PR. The stacked PRs each show the diff of the tasks before them (the weakness named in docs/review-queue-design.md, why not stack).
So the single PR needs one new thing, not a new process: a goal PR mode.

THE NEW THING: GOAL PR MODE (task T-00, its own normal PR first)
- A goal row can say pr mode goal. Publish then pushes the tip of the latest task branch to one goal branch (umwayi/g-NNNN) instead of one branch per task, and opens ONE draft PR for the goal, once. Each later task in review is another commit pushed onto the same PR.
- A task is in review when its commit is on the goal PR and the guide has accepted it. The PR is marked ready only when the last task is accepted. The owner gives one merge word. When the PR merges, every task is seen as merged (the ancestor rule already does this).
- The PR text names every task with its story line first. Counts only, no helper output, as today.
- A fix try of a task that is already in review is a new commit at the tip of the goal branch (a fixup commit), never a rewrite of an earlier commit. This keeps the line straight. This is my recommendation; the builder decides and says why.
- Conflict step, repair try, CI fix try and the 3 try cap work on the goal PR exactly as on a task PR.
- Per task checks stay small (the task's own tests). The full CI of 11 checks runs on each push of the goal PR (about 20 minutes). Push after each accepted task, not after each commit.
- Likely an owner stop (goalpush, goalpr, goalrun never list). The builder says. T-00 goes through the normal loop in the umwayi slot, the owner gives the merge word.
- Planted faults to test: a task commit lands on the wrong branch; two tasks push at once; a fix commit rewrites history; PR marked ready too early; merge of the PR leaves a task not merged.

HOW THE PACE RULE FITS
The goal PR is the one umwayi PR. The outside slot stays free for the builder's hand work (hub PR, answers, exceptions). While the goal PR is open, other umwayi self goals wait behind it (G-0120 style fixes, Q-0185 to Q-0190). Owner decides: accept that wait, or let the small fixes in T-00 and the prevention goals run first (my recommendation: finish what is queued and open now, then start the goal).

THE GOAL: MODAL RUN (tasks T-01 to T-09, one commit each, each its own check)
Design rule: one project equals one root equals one Modal volume equals one supervisor. Today one supervisor per root works and two on one root exit 3. So one container per project, each with its own clone and volume. No lock scope change in this goal. Many projects in one process comes later (G-0233, G-0241).
T-01 weight 10. Linux base. First real run of the three suites of deploy/modal_app.py on Modal (smoke, goal, landlock), the Mac assumptions fixed, a result note. Cloud runs labelled cooperative. Owner says go for the run.
T-02 weight 15. Projects. Design note (docs only) first: project equals root, registry, budget per project, what is shared (only main), what is not built. Then deploy/projects.json (id, kind self or hackathon, repo URL, branch prefix, volume name, queue file, daily spend cap in UU, schedule), its loader and tests, and a check that a hackathon repo is public and has an open source licence.
T-03 weight 15. Driver. A container entry that clones to the volume at first start, runs the goal loop in slices inside Modal's time limit, commits the volume after each task, restarts from the logbook after a kill. A scheduled start per project. Resume test: kill mid task, show the task moves on from its last logged state.
T-04 weight 10. Headless sign-in and secrets. Code that reads only the names of Modal Secrets (a fine grained GitHub token, public repo and draft PRs only; the Muse key; the ntfy topic). umwayi never reads, prints or stores a value. One tiny real goal on Muse, cap about 300 UU. If Claude Code or OpenCode cannot sign in headless, say so and use Muse only.
T-05 weight 10. Notifications over ntfy. Reach the owner only on: needs owner (owner stop task done as a draft, owner queue row, three failed fix tries), budget (heads up at 50, 20, 10 percent, stop at 5), done (goal finished, PR opened), kill. All else in one daily digest. Messages hold ids and counts, never code, paths or secrets. Tests use a fake ntfy server. The topic name is random and lives in a Modal Secret.
T-06 weight 10. Unattended safety. A daily spend cap per project counted by the governor, a stop flag on the volume (one command sets it, the loop ends within a slice), cooperative label in every report, nothing is ever submitted to Devpost or any site, a blocklist scan for company names and employer data before any push of a hackathon project.
T-07 weight 10. Hackathon lane. A project of kind hackathon: goals from its own queue, open source licence, draft PRs to its own public repo only, notify on done. One public toy project proves it. No real hackathon project starts before T-02 is merged.
T-08 weight 10. Proof. (a) fake model, two projects at once on Modal, no conflict; (b) real model, one small goal on the self project, a draft PR from Modal with the built-by mark; (c) an outside PR merges while the goal PR is open, and the loop's time to clear the conflict is recorded.
T-09 weight 10. Docs, known limits (each unproven item), end review page: tasks done, stopped and why, credits used, logbook chain check, items waiting for the owner.
Total weight 100, plus T-00 as a separate PR before the goal.

WHAT THE USAGE LIMIT DOES TO THE LOOP (new risk, ask the builder)
The helpers run Claude Code. When the Fable allowance is spent, a helper call fails. If that counts as a failed try, three hits stop a task and the goal stalls for a reason that has nothing to do with the code. Ask: is a usage limit exit a pause, or a failed try? Recommendation: a pause that waits and retries after a set time, and it does not count as a try. Queue it as a goal before the Modal goal starts. Also ask which model each role uses and how to set Fable for the builder only.

VERDICT (unchanged in kind, longer in time)
Feasible in part. T-00 adds about 3 to 5 hours, through the normal loop and one merge word. Whole work about 16 to 22 hours wall time, inside the roughly 48 hours to Sunday night if the owner acts quickly.
- By Sunday evening, my guess 80 percent: T-00 to T-06 merged as one PR, with a Modal run, resume and notifications shown.
- 55 percent: T-07 and T-08 as well (two projects side by side, one real model goal).
- Not proven and the PR must say so: weeks of unattended running, Landlock enforcement under Modal, Claude Code headless sign-in, many projects in one process, a finished hackathon project.

CUT ORDER IF USAGE RUNS SHORT
Cut from the end: T-08 (b) and (c), then T-07, then T-08 (a) to one project, then T-06 to the spend cap and the stop flag. The goal PR is marked ready at the last accepted task and its text lists the tasks not built. Because each task is a commit, nothing is lost by stopping.

USAGE CHECK (I cannot read the Fable meter; the usage page is blocked to my browser and no source holds a measured cost)
1. Before T-00 note the percent left in the current window (r).
2. After T-00 and T-01 (about weight 15 in effort) note the percent used (u).
3. Whole job is about u times 100 divided by 15, in percent of a window.
4. Available is r plus 200 (the two resets), if each reset gives a full window and no weekly cap binds. Check for a cap.
5. Go on if the job is at most 75 percent of available. Otherwise use the cut order.
Example: r 60, u 12, job 80 percent, available 260. Fine. If u is 40, job is 267, cut T-08 and T-07.
Because the loop runs the tasks, a reset pauses it when a helper fails on usage. With the pause rule above it resumes alone after a reset.

WHAT ONLY THE OWNER DOES
1. Merge word for T-00, then for the goal PR (and an approval of the goal plan as for any goal).
2. Go for the first real Modal run (T-01).
3. Creates the Modal Secrets himself before T-04: a fine grained GitHub token (public repo, draft PRs), the Muse key, a random ntfy topic name. Never in chat.
4. Installs ntfy on his phone and subscribes to the topic.
5. Go for the first real model run (T-04 test, T-08 b).
Open: the per lane PR rule of the 12-10 plan is replaced by the pace rule; I recommend closing it.

WHAT GOES TO THE BUILDER (when the owner says yes, as one channel row)
1. T-00: build goal PR mode as a normal task through the loop, in the umwayi slot, per the section above. Answer first: is it an owner stop, which files, how a fix after a later task is handled, the planted faults.
2. Queue the usage limit pause (not a failed try) and the per role model question.
3. After T-00 merges, queue the Modal goal as one goal with tasks T-01 to T-09, pr mode goal, each task with its own check in the exact shape (python3 -m unittest tests.NAME passes). The planner writes the checks; the owner approves the plan as for any goal.
4. Hold the Modal goal until the hub PR (G-0227) and the queued prevention goals are merged.
5. No hand work inside the goal: on a failure the builder fixes it and queues a prevention goal, as the pace rule says.

PART B: THE PANEL (owner chat, 2026-12-11 14:30). A second goal, after the Modal goal, with its shadow mode started early.
OWNER WORDS
Include the shuffle plan. Muse Code, OpenCode and Claude Code: one builds, the other two judge, and the roles shuffle at random. On agreement the two judges merge PRs. They approve plans and any other command line decision umwayi-os needs. Only errors where they cannot see eye to eye reach the owner or admin. The work is fully automated.

WHAT THIS CHANGES IN THE RULES (owner decision, owner stop, written as D-112 when confirmed)
Today: umwayi never merges its own PRs; the owner gives the merge word; the owner approves plans and Ask me first answers. The panel replaces the owner's word in the classes below. It needs a new rules action goal_merge (Ask me first until the owner writes a Yes rule per repo and per class), a panel approve for plans, and a panel answer for Ask me first. Each goes through the rules gate and the logbook, like any action.
THE PROTOCOL
1. Roles per task: one builder, two judges, picked by a seeded random draw. The seed, the three names and the roles are logged before the task starts. The judges are never the builder. A judge reads the PR, the plan, the check results and the CI. It writes a verdict (accept or reject, and reasons as fixed codes plus one line) before it sees the other judge's verdict.
2. Agree and accept: the PR merges. Agree and reject: the builder gets the reasons as a fix try (the three try cap holds). Disagree: one round, each judge sees the other's reasons once and may change its verdict. Still split: it reaches the owner. That is the only normal case that reaches him, plus errors (a third failed fix try, budget stop, a never list hit).
3. Merge conditions that no vote can waive: all CI checks green, no conflicts, task checks passed, the judges' verdicts and the builder's work are on the logbook chain.
4. Veto window: after both judges accept, the owner is told once (ntfy) and has 30 minutes to say stop; no answer means merge. Recommendation: keep it for the first 20 merges, then drop it for docs and test only PRs.
5. Same for plans: two judges approve a goal plan; a split goes to the owner.
NEVER DELEGATED (a vote cannot decide these; they always wait for the owner)
Any change to rules.yaml, autonomy.yaml, guidance.yaml, units.yaml, agents.yaml, guard lists, workflows, safety files or the mode file. Raising a budget or a spend cap. Adding or touching a secret. Setting the enforced flag. Anything that publishes or submits outside the repo (Devpost, a post, a release). A merge of a PR whose three agents are not all different. A employer file anywhere.
WHY THESE LIMITS (my reasoning, the owner decides)
The three agents may share blind spots, and two of them agreeing is not proof. Also two judges that run free or weak models can accept a bad change. So: shadow mode first, class by class, then the veto window, then fewer limits as the record earns it.
SHADOW MODE (the proof that decides when auto merge turns on)
The panel judges PRs and merges nothing. The owner and I still merge. We record each verdict next to the owner's real decision and my review points. There are about 20 merged PRs from the last two days (PRs 338 to 357) to replay as test data. Turn auto merge on for a class only when, over at least 20 PRs of that class, the panel's verdict equals the owner's and no accepted PR later needed a fix commit. Order of classes: docs only, tests only, code outside the owner stop files. Never the never list.
WHAT IS UNPROVEN TODAY (each is a task, not a given)
- OpenCode has no agent run, only chat over ACP in the example config; a run through umwayi is not verified. Muse: the gate saw tool calls but Ask me first did not stop the tool (finding a, status unknown now). Neither has a recorded enforced run. A judge only reads, so a read only, gated run may do first.
- Muse and OpenCode as builders: their free models may fail a task more often than Claude Code. The shuffle then costs tries. Measure the failure rate per agent in shadow mode and weight the draw if the owner agrees.
- Cost: every judge run costs credits (Muse free credits, OpenCode free route, Claude Code on the Fable allowance). Two judge runs per task triples reading cost.
TASKS (goal P, after the Modal goal; each a commit of one PR in goal PR mode)
P-01 design note (docs only): roles, draw, verdict format, never list, split rule, veto window, what is not proven.
P-02 the draw and role log, with tests (seed logged, builder never judges).
P-03 read only judge run for each of the three agents, gated, one verdict file per judge.
P-04 shadow mode: judges vote on open PRs and on the PRs of the past two days, results in a table next to the owner's decisions.
P-05 the vote rules (agree, one round, split to the owner, fix try on reject) with planted faults.
P-06 goal_merge action and the merge step through the rules gate, behind a Yes rule per class; never list enforced by a test that tries each item.
P-07 plan approval by two judges and the Ask me first answers by two judges (never list excluded).
P-08 notification of a split, an error, and a veto window start.
SIZE AND TIME (guess, plus or minus 50 percent)
Eight tasks, one PR, about 3 to 5 days after the Modal goal. Not by Sunday. By Sunday evening, my guess is a 25 percent chance of P-01 and P-02 only. Shadow mode (P-04) needs the Modal goal's notification and loop work and about 20 PRs of data.
RECOMMENDED ORDER
Finish the running tasks. Run goal M (T-00 to T-09). Start P-01 as soon as T-02 is merged because it is docs only. Then P-02 to P-05, then shadow mode runs while the rest of the queue is built. Auto merge turns on only after shadow results.

PART C: PENDING WORK CARRIED INTO G-0256 (added by the builder, 2026-12-11 14:40, on the owner's word in chat)
The owner said: any remaining task falls under G-0256, including the separate lanes and the locks. This replaces VERSION 3 CHANGES point 4 ("Locks. Not part of this goal"). Nothing here starts until the owner says so. The list is checked again at the start, because PRs still merge.

OWNER DECISION, 2026-12-11: G-0256 is built as one large pull request outside umwayi-os, by Fable 5, after the owner switches to it and says go. This is the stated good reason for an outside PR: the Modal runner does not exist yet, so umwayi-os cannot build it. The normal routine (umwayi-os builds umwayi-os through goals, one outside PR at a time) resumes once it is built and merged. The PR body says Owner stop: yes and carries a Story of at least 100 words. The files the plan lists as never delegated to a vote stay the owner's to review in that PR. The C0 checks, the secrets rule (created by the owner, never read or printed), and the public repo and free credits only rule all still apply. Nothing starts before the owner says go.

C0. START CHECKS (first thing G-0256 does, before T-00; the owner's word of 2026-12-11: nothing runs in umwayi-os until G-0256 starts)
1. Update the root: pull umwayi-self main with fast forward only (it was 43 commits behind after the last merges). Check that no PR is open, no task is running and the loop is stopped.
2. Test the run id point of G-0261 (PR 361): can a helper given another live run's id keep that run's spend out of the budget count? Add a test with a forged id. If it can, stop and make it an owner stop.
3. Read PART C again against the queue and the open PRs: PRs merge while the plan waits, so every line below may have changed.
4. Ask the owner once for what only they can give: the Modal Secrets (created by the owner, never read or printed), the change to the spec lines about one helper at a time (needed for L-01), and the two rows not yet queued (pause on a usage limit; which model each role uses).
5. The loop does not restart itself since PR 364. Until the outside starter exists, start it by hand after a merge. Plan new goals only on the owner's word: the loop plans by itself since G-0134 and that spends budget.

C1. BUILT BRANCHES
All merged on 2026-12-11: the run id (PR 361) and the planning lane (PR 363, replaces the failed G-0120). Nothing built waits.

C2. LOCKS AND LANES (tasks, in this order; recommended right after T-00)
Done already: queue.md has one writer and a budget reservation is one step (PR 357); the repair lane has its own lock (349, 350, 352).
- L-01 planning beside a build: goal runs take run.lock shared plus an exclusive lock per worktree; jobs, workflows, chat, settle-lost and plain agent run stay exclusive. Needs the owner's change of the spec lines that say one helper at a time (requirements.md 264, 1466, 1622, 1725, 1736, 1750, 1879).
- L-02 what two helpers at once would trip: take_main holds the plan lock too; a busy logbook is retried and does not kill a helper; the run lock probe is shared; one telemetry capture path; shared helper config in the home folder (not verified safe); trouble.py records each collision.
- L-03 two builds at once: a live task is not marked lost and its worktree not swept (a lock per task); the goal budget sees a sibling's spend in flight; the repair locks are reviewed; the worktree cap of 8.
Projects as separate OS users (T-02) do not replace these: they cover separate projects, not two builds of the self project.

C3. FINISHED GOALS
All merged: G-0130, G-0132, G-0133, G-0134, G-0135 (PR 364), G-0136 (PR 365).
The goal loop was stopped for the hand merges, so the goal records of G-0134 to G-0136 may still say "in review" until a goal command observes the merges.
From G-0134 on, a running loop plans the next goal by itself when little approved work waits. That spends budget. Start it only on the owner's word.
- New: a starter outside the goal system. Since PR 364 the loop takes a moved main, prints the command that starts it again and exits 3. It never starts itself (owner choice: the one process start guard stays). T-03 needs this starter.

C4. UNFINISHED GOALS (rework on their own branches, or drop with a reason)
G-0127 one fix try on a code conflict; G-0131 the loop marks its own draft ready (Q-0180); G-0098 the tester's reason (check what PR 355 already covers); G-0089 and G-0061 T-03 stopped (Q-0190). Older failures to close or rework: G-0044, G-0047 T-04, G-0048 T-02, G-0049, G-0071, G-0079.

C5. OPEN QUEUE ROWS TO JOIN AS TASKS
Before T-00 (new, not yet queued): a usage limit exit is a logged pause, not a failed try; which model each role uses.
Conflicts and publish: Q-0075, Q-0174, Q-0197 (code conflicts), Q-0175 (known limit numbers), Q-0093, Q-0098, Q-0099, Q-0133, Q-0114.
Self running: Q-0201 (one list of what waits for the owner), Q-0202 and Q-0187 (rework dropped tasks), Q-0198 (a behaviour change cannot pass the old test), Q-0079.
Reasons and reports: Q-0189 (rest of the silent failures), Q-0104, Q-0094, Q-0112, Q-0123.
Check and close if already covered: Q-0132 and Q-0188 (355), Q-0169 (356), Q-0140 (353), Q-0157 (351), Q-0149 and Q-0150 (lanes), Q-0192 to Q-0206 once their goals merge, the "ended with a known limit" rows, and stale "plan waits" and "conflicts with main" decision rows.
Owner decisions still open: Q-0028 (guard files changed during a run), Q-0080 (the panel, Part B), Q-0081 (central context).

C6. REVIEW POINTS NOT STARTED
G-0253 to G-0261 in the channel (PRs 355 to 361).
Check first: G-0261 point 1. A helper that is given the run id of another live run might keep that run's spend out of its budget count. Not tested either way. If it can, it is an owner stop.

C7. KNOWN BEFORE T-01
On this Mac, main fails 3 tests in tests.budget.test_run_golden and 1 in tests.agents.test_broker_wiring. CI on Linux passes them.
