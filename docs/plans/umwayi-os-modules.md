# umwayi-os: the modules after shadow mode, as goals and tasks

Written 2026-12-14 by Claude Code from the owner's words of that day. It is a plan to pick up later, not work in hand.

## How to read this

- The current module is **shadow mode**. Nothing here is built, queued or proposed until the owner moves the line "Current module" in `main-goal.md` of the goal root.
- Each **goal** is one pull request that shadow mode can build end to end, with its checks.
- Each **task** is a step inside that goal, in build order.
- A line marked **Chat first** is not clear enough to build. The owner's rule: the panel raises it as a conversation, and it goes on the queue only once it is something shadow mode can build end to end.
- "Exists today" lines were read from the umwayi-os code on 2026-12-14.

## Module 1: main goal creation

The build plan for this module is `docs/plans/muse-try-07-main-goal-creation.md` (2026-12-15). Where the two differ, that file is current.

Module goal: umwayi-os builds from the main goal by itself, through deterministic code, and a person makes a main goal by talking with the panel.

Exists today: `deploy/maingoal.py` reads `main-goal.md`, asks one guide "are we there" when fewer than 2 plannable rows are open, and adds at most 5 task rows. A terminal talk (`--talk DRAFT --panel A,B,C`) writes the file when the owner types `agree`.

### Goal 1.1: one module at a time, in code

1. Read the part "Current module" of `main-goal.md` in code. A file without it, or with a name that is not a module of the file, is refused with one fixed line.
2. Send the whole file as context, and name the current module in the question as the only one tasks may be for.
3. Refuse an answer row that names another module. Test: a planted answer for another module adds nothing.
4. A status line says which module is current and since when.

### Goal 1.2: the question asks for goals, not tiny tasks

1. Change the question text: each item is one goal that shadow mode can build end to end in one pull request, with how to check it.
2. Each item carries a field "clear: yes or no" and, when no, the open question.
3. An item with "clear: no" is never added to the queue. It is kept in a file of open questions for the chat.
4. Tests for each of the three paths.

### Goal 1.3: three questions on an empty queue

1. Ask in order: are we there yet; what can be added that satisfies the main goal or gets us closer; which efficient systems that exist today can we emulate.
2. Keep the three answers in one record with the date and the main goal's hash, so the same question is not asked twice for the same file and queue.
3. A cap on asks per day, as today.

### Goal 1.4: the panel judges the answers

1. The answers go to the panel as one vote, with the same judges rule and vote record as a pull request.
2. Two accepts: the proposed goals go on to vetting. Anything else: nothing is added, and the reason is kept.
3. Test: a reject adds no row and spends no second vote for the same answers.

### Goal 1.5: the main goal file is updated on agreement

1. On two accepts, a proposed addition to `main-goal.md` is written as a dated part, never a rewrite of the owner's text.
2. One logbook entry per change, with the hash before and after.
3. **Chat first:** `main-goal.md` is on the list of files only the owner changes. Does the panel's agreement change the file directly, or does it wait for the owner's yes each time?

### Goal 1.6: tasks are drawn and vetted

1. Draw goals from the updated file for the current module only.
2. The panel vets each drawn goal: buildable end to end, has a check, not a repeat of an open or closed row.
3. Only vetted goals are added to the queue. The others go to the open questions file.

### Goal 1.7: the first main goal is made in the chat

1. The talk that exists at a terminal is given the same steps as above: the panel judges the idea, says which existing systems it resembles, and what niche is left.
2. The talk ends with a main goal file that has modules and a current module.
3. **Chat first:** how the panel finds existing systems to compare with (its own knowledge only, or a search), and what it may send outside the repository.

### Goal 1.8: a continued conversation updates the main goal

1. A later message in the project chat can propose a change to the main goal.
2. The change goes through goals 1.4 to 1.6.
3. Depends on module 3, goal 3.2 (the chat area). At a terminal first.

## Module 2: users and user accounts

Module goal: a person has an account and up to 10 projects, and the owner is the admin.

Exists today: no accounts. One file of the driver's home lists projects for one machine and one owner.

### Goal 2.1: the account and project records

1. A record for a user (id, display name, role: admin or user, created date) and for a project (id, owner, name, root, created date).
2. A user holds at most 10 projects. The number is one named value, easy to change.
3. The owner is created as the admin, with the self build of umwayi-os and the hackathon projects as the first projects.
4. **Chat first:** where the records live (a file per user, or a database), and whether one machine or a hosted service comes first.

### Goal 2.2: sign-in

1. **Chat first:** the whole goal. Which sign-in method, where secrets are kept, and what a free option allows. A password, token or payment step is never built without the owner's decision.

### Goal 2.3: a project belongs to one user

1. Every read and write of a project checks the user. A user never sees another user's project, chat, tasks or stories.
2. The admin can list every project and its state, and nothing private inside it unless the user shares it.
3. Tests that plant a second user and try each read.

### Goal 2.4: start and stop a project

1. A user starts a project: a root, an empty main goal draft, a chat.
2. A user stops a project; nothing is deleted without a second confirmation.
3. The eleventh project is refused with one fixed line.

### Goal 2.5: budget per user and per project

1. Each project has its own day cap; a user has a cap over all their projects.
2. **Chat first:** who pays for helper runs of another user's project, and what the free limits are.

## Module 3: the user interface

Module goal: a person sees and steers their projects without a terminal.

Exists today: pages under `ui/`, among them a goal map and a command map. No account, chat, task board or story view was found; the rest of `ui/` was not read for this plan.

### Goal 3.1: the project list

1. A page that lists the user's projects with the state of each (current module, open goals, what waits for the user).
2. Reads through one read only interface, never the files directly.

### Goal 3.2: the chat area

1. One chat per project, where the user talks with the panel.
2. The conversation history is kept and shown, with dates and who said what.
3. A message that asks for a change to the main goal starts goal 1.8.
4. **Chat first:** whether answers arrive live or on the next slice, since a panel answer costs helper runs.

### Goal 3.3: the main goal view

1. Show `main-goal.md` as it is now.
2. Show how it grew: each dated change, with what was added.

### Goal 3.4: the task board

1. One column per shadow mode step: queued, planning, building, review, pull request open, checks, panel vote, merged, needs you.
2. Each task is a card in its column; the board reads the same state the loop writes.
3. A card that needs the user says what the question is and takes the answer.

### Goal 3.5: the mind map

1. A tree: the main goal, its modules, each module's goals, each goal's tasks.
2. The current module is marked; a finished goal is marked.
3. The existing goal map page is the starting point.

### Goal 3.6: the story and the video on a task

1. A card opens the story the builder wrote for that task.
2. When videos are on for the project, the card links the video.
3. Videos stay off unless the user turned them on.

### Goal 3.7: the project bible

1. Collect the stories of a project's merged tasks in order.
2. Write one document from them: why the project exists and which real world problems it solves.
3. The document names only what the stories say; nothing is invented.
4. **Chat first:** who reads the bible (the user only, or the public), since stories may hold private details of a user's project.

## Order

The owner sets the order. The dependencies read from the goals above:

1. Module 1, goals 1.1 to 1.6, need nothing from the other modules.
2. Module 2, goals 2.1, 2.3 and 2.4, come before any page that shows more than one user.
3. Module 3 needs module 2 for more than one user; goals 3.3, 3.4 and 3.5 can be built for one root first.
4. Goals 1.7 and 1.8 in their final form need goal 3.2.

## Open questions for the chat

Collected from the "Chat first" lines: 1.5, 1.7, 2.1, 2.2, 2.5, 3.2, 3.7.
