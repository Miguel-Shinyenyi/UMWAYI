Entries before 2026-10-01 are in `archive/SYNC_LOG/2026-09.md` (A-011 in `archive/INDEX.md`).

## 2026-10-01 (CV confirmed live, Hashnode dropped from the site)

- Source: Miguel confirming the CV push and deciding Hashnode isn't worth paying for.
- Updated: `backlog.md` (Hashnode-pipeline item closed), `site/links.md` (Hashnode entry
  removed), `journal/entries/2026-10-01.md` (new). `index.astro` in `miguel-site` needs
  its Hashnode-label lookup switched to `dev.to` to match.
- What moved: re-cloned both repos fresh and verified the CV addition end to end rather
  than trusting the push message, the file exists at `site/files/Miguel_Shinyenyi_CV.pdf`,
  the sync script copies it, a local build produces a valid 2-page PDF at
  `dist/files/Miguel_Shinyenyi_CV.pdf`, and a running `astro preview` serves it at a real
  200, with "Résumé (PDF)" showing first in the footer. Separately, Miguel decided Hashnode
  isn't worth its Pro plan just to stay in the cross-post pipeline (dev.to and LinkedIn
  already work for free, Medium was already out), so the homepage's "All articles on
  Hashnode" link moves to dev.to and Hashnode drops out of the footer's profile list. The
  Hashnode account itself is untouched.
- Confidence: the CV confirmation is a real build and a real HTTP 200, not a push message
  taken on faith. The Hashnode change is content-only on the UMWAYI side (done here); the
  matching `index.astro` edit in `miguel-site` is written up but not yet applied anywhere.

## 2026-10-02 (journal, weekly summary) and 2026-10-09 (reconciliation restudy, UI prompt, two articles)

- Source: the 2026-10-02 journal entry and the 2026-09-21 to 2026-09-27 weekly summary, both
  pushed without a log entry. Then Miguel's reconciliation explain-back (2026-10-02 evening),
  his answer on the correction path, and the 2026-10-09 requests: a full UI rewrite prompt, a
  journal entry, and two articles.
- Updated: `journal/entries/2026-10-09.md` (new), `backlog.md` (eleven new open items, one closed
  restudy item), `projects/settlement-engine.md` (new reconciliation restudy section, and the
  ledger-consistency line corrected from "not yet built or verified" to built and verified),
  `site/philosophy/more-copies-is-not-a-better-life.md` and
  `site/tech/what-the-reconciler-cant-see.md` (new), `site/tools/illustrations.py` and two new
  illustrations in `site/illustrations/`.
- What moved: reconciliation was explained cold, then checked against the code on `dev`. The
  check corrected the explanation in three places (UNKNOWN with a reference is auto-resolved,
  nobody is alerted, resolving does not change data) and found a fourth problem not asked
  about (settlements stuck UNKNOWN with no reference are invisible to reconciliation). A UI
  rewrite prompt was written for Claude Code, grounded in the real frontend, load test,
  observability and seed files, with six known gaps the UI must show and not fix. The Lab
  design came from three choices Miguel made: real engine in a sandbox, Lab public, staging
  data behind login. Both articles built against the real site code and looked at at phone and
  desktop width.
- Confidence: the reconciliation findings are from reading the code, not from running it. One
  is stated as read-only: that a resolved settlement mismatch reopens on the next run. The UI
  prompt has not been run. The philosophy article's two skeletal-health sources were not
  opened (one page errored, one rate-limited), so only their existence is confirmed. An earlier
  reply on 2026-10-02 said UNKNOWN gets auto-resolved without the condition that it needs an
  external reference, corrected on 2026-10-09.

## 2026-10-11 (push checked, one site build failure traced to a file I handed over)

- Source: Miguel asking to check the 2026-10-09 push, then confirming a fix and a hold.
- Updated: `journal/entries/2026-10-11.md` (new), `projects/settlement-engine.md` (hub copy, pushed as `410b28d`), `SYNC_LOG.md`.
- What moved: the hub was cloned fresh and every file from the 2026-10-09 delivery was compared with what landed. All matched apart from date formats, line wraps and trailing newlines. The site's project page for the settlement engine had been replaced by me without its front matter. The site build rejected it against the project collection schema, which explains why neither new article went live until the front matter was restored (`bd822f7`). Reproduced both ways with a real build. The hub's own project file was separately stale and is now updated. Journal excerpt publication was put on hold by Miguel.
- Confidence: the build failure and the fix are reproduced, not inferred. The live site state is Miguel's word, not checked from here.

## 2026-10-13 (MCP server merged, practices recorded, journal caught up)

- Source: Miguel's report of the day, plus a check of the Invoice-Financing `dev` branch.
- Updated: `journal/entries/2026-10-13.md` (new), `docs/agent-practices.md` (new), `MASTER_CONTEXT.md` (new rules, stale status lines corrected), `backlog.md`, `projects/settlement-engine.md`, `SYNC_LOG.md`. New `CLAUDE.md` files handed over, not yet in any repo: this hub, Invoice-Financing, Routine Machine, miguel-site, and a user-level one for Miguel's machine, so the practices apply to every project.
- What moved: the Lab UI and an MCP server over it are merged to `dev` (`badc0d4` on 2026-10-09, `e4ffadf` on 2026-10-13). The backlog items for running the Lab prompt and for the mismatch reopen loop are closed, the second on the strength of an observation recorded in the repo's own `docs/mcp.md`. A set of working practices (trigger, structure, steering, pruning, verification first) was mapped against what already exists and added where missing. One new rule was added to `MASTER_CONTEXT.md` from a caught mistake. Stale lines in `MASTER_CONTEXT.md` about cross-posting and the settlement engine were corrected.
- Confidence: the MCP and Lab numbers (13 tools, 110 unit tests, 34 integration tests, 7 of 7 evals, the load run) are read from the repo's docs and results file, not rerun here. The practices are Miguel's notes from videos, recorded as his understanding. Whether they improve outcomes is not measured. A way to measure it is in `backlog.md`.

## 2026-10-14 (open source workstream started, first fix built)

- Source: Miguel asking for open source work on MCP servers tied to his path, to be listed, worked one by one, documented and written up. Earlier the same day: Supabase job postings read in a browser, and the Routine Machine decryption prompt written.
- Updated: `projects/open-source.md` (new), `MASTER_CONTEXT.md`, `backlog.md`, `journal/entries/2026-10-14.md` (new), `SYNC_LOG.md`. Added under `open-source/supabase-mcp/457/`: the patch for supabase/mcp #457, the text for the issue comment, and the pull request description.
- What moved: five repositories were checked as targets. supabase/mcp is first. Issue #457 was read in full and reproduced against a clone: 7 new tests failed before the fix. A quote-aware statement split fixes it and keeps the old warnings for dynamic SQL. Tested on a clean clone, and compared with the old code over 200,000 generated statements. Miguel chose: Claude builds and verifies, one article per merged pull request, tracker in `projects/open-source.md`, first issue #457.
- Confidence: unit tests, lint and type check ran here. One existing test (`index.test.ts`) fails with and without the patch because it needs network access. The fix was not run against a live Supabase project. The maintainers have not accepted the issue. CONTRIBUTING requires that before a pull request.

## 2026-10-14 (open source: process learned, board set up, one flaw owned)

- Source: Miguel's two corrections to the open source plan: contributing is communication and waiting, so check how past issues were handled; and several issues can run while waiting. Also his Claude Code's findings on supabase/mcp #457 earlier the same day.
- Updated: `docs/open-source-process.md` (new), `projects/open-source.md` (process section, targets, pipeline board, decisions, open questions), `MASTER_CONTEXT.md` (principle updated, new rule from a caught mistake, open thread), `backlog.md` (open source items), `journal/entries/2026-10-14.md`, `SYNC_LOG.md`.
- What moved: pull requests and issues in supabase/mcp and modelcontextprotocol/java-sdk were read in a browser. Findings are in `docs/open-source-process.md`: outside pull requests often wait with no review, one outside fix merged after a design change was requested, #459 took eight days to approval and was not merged, and the java-sdk `good first issue` items each have two to five pull requests. mcp-evals is dormant. The first shortlist of follow-up issues was wrong: all five were taken or not code in that repository. My fix for #457 missed `DO` and `CREATE FUNCTION` code strings, which Miguel's Claude Code found; pull request #470 was closed. A three-slot board was started: #457 waiting, java-sdk #859 and #882 as reproductions.
- Confidence: the page contents are from reading the pages on 2026-10-14. Dates of merges and reviews come from those pages and the git history, not from the GitHub API, which this environment could not reach. Nothing in the board has been run yet except #457. Two repositories are a small sample for how long waits are.

## 2026-10-14 (java-sdk #859 and #882 reproduced, comments posted)

- Source: Miguel's request to reproduce two open java-sdk issues and write up evidence, then to post the comments.
- Updated: `open-source/java-sdk/859/` and `open-source/java-sdk/882/` (new: `results.md`, `issue-comment.md`, `reproduction/`), `projects/open-source.md` (board slots 2 and 3, issue log), `backlog.md`, `SYNC_LOG.md`.
- What moved: #859 confirmed that a servlet `tools/call` blocks a Tomcat worker and that requests queue, on SDK 2.0.0 and 2.0.1, NIO and NIO2. The reported NIO2 hang did not reproduce. #882 reproduced the exact timeout message on 1.1.0, 1.1.4 and 2.0.1 against a stub server and named the server replies that cause it. Both comments were posted by Miguel's account on 2026-10-14. No pull request was opened.
- Confidence: results come from 60 runs (859) and 252 results (882), all saved under `reproduction/out/`, on one machine over loopback. The reporters' own servers were not available, so the cause of the 859 hang and the server behind 882 are unknown. The comments ask for those details.

## 2026-10-14 (supabase-kt #415 researched, comment posted)

- Source: Miguel's request to work supabase-community/supabase-kt issue #415 (Supabase Auth in a custom backend), then to post the comment and record it.
- Updated: `open-source/supabase-kt/415/` (new: `notes.md`, `issue-comment.md`), `projects/open-source.md` (board slot 4, targets, issue log, decisions, open questions), `backlog.md`, `SYNC_LOG.md`.
- What moved: the research found that `Auth#getClaims()` (PR #1141, merged 2026-02-06) already provides signature and expiry verification, so the comment proposes a narrower plan and asks five design questions. The comment was posted by Miguel's account on 2026-10-14. No code was written and no pull request was opened. The contribution rules include an AI policy that discourages AI for logic code.
- Confidence: the findings come from reading the repository, the issue and pull request threads, the Supabase documentation (three pages cited in `notes.md`) and the Spring starter source. Nothing was built or run. The documentation does not name a default signing type for new projects.

## 2026-10-14 (posthog-android #577 researched, comment posted)

- Source: Miguel's request to work PostHog/posthog-android issue #577 (remote config payload in the Java server SDK), then to post the comment and record it.
- Updated: `open-source/posthog-android/577/` (new: `notes.md`, `issue-comment.md`), `projects/open-source.md` (board slot 5, targets, issue log, decisions, open questions), `backlog.md`, `SYNC_LOG.md`.
- What moved: the research found that `getRemoteConfigPayload` exists in Node.js and Python but not in `posthog-server`, that no published spec defines it, and that CONTRIBUTING and AGENTS.md require an agreed API shape in the issue before any code. The comment proposes the signature and asks four questions. It was posted by Miguel's account on 2026-10-14. No code was written and no pull request was opened. The repo has an AI policy that asks for disclosure in the PR and for the contributor to own and test the change.
- Confidence: the findings come from reading both SDKs' source, the sdk-specs repo, the posthog-server code, three merged pull requests and the contribution files. Nothing was built or run, and the real endpoint was not called, so the response shape is taken from Node's source comment.

## 2026-10-14 (spring-ai #4542 fixes verified, comment posted, clones removed)

- Source: Miguel's request to verify the open fixes for spring-ai #4542 instead of adding a fourth, then to post the comment on PR #6932, clean up the clones and record it.
- Updated: `open-source/spring-ai/4542/` (new: `notes.md`, `results.md`, `review-comment.md`, `reproduction/`, `reproduction-1.1.8/`, `evidence/`), `projects/open-source.md` (board slot 6, targets, issue log, decisions, open questions), `backlog.md`, `SYNC_LOG.md`.
- What moved: the bug reproduces on Spring AI 2.0.1 and 1.1.8. PR #6932 passes style checks and all 1376 module tests; PR #6830 fails style and leaves 5 tests failing. Both PRs behave identically at runtime, fix the empty Flux, and break structured output and partial results on errors. The comment on #6932 was posted by Miguel's account on 2026-10-14. No pull request was opened. JDK 17 was installed with Homebrew; 460 MB of clones and worktrees were deleted.
- Confidence: each result comes from a saved run, repeated twice, on one machine over loopback, with the PR diffs applied to the 2.0.1 tag. Single `Flux<CallToolResult>` element flags, the sync server and the fix on older branches were not tested.

## 2026-10-14 (evening: no cap on open source, luxury trap article, restudy questions)

- Source: Miguel's evening message: open source is a numbers game with no cap, his Sapiens reading (numbers over comfort, surplus food and politics, wars, art and philosophy), a video on the AI hype and fundamentals, the next book (Roitblat), and two laws (requisite variety, resonance), then the article logged on 2026-10-13 and the next restudy step. Before that, the live check of all six posted comments.
- Updated: `projects/open-source.md`, `docs/open-source-process.md`, `MASTER_CONTEXT.md`, `backlog.md`, `SYNC_LOG.md`, `journal/entries/2026-10-14.md`. New: `site/philosophy/a-convenience-is-hard-to-give-back.md`, `site/illustrations/a-convenience-is-hard-to-give-back.svg`. Changed: `site/tools/illustrations.py` (one new scene).
- What moved: the cap on issues in flight is gone. The live check found that the java-sdk #859 comment asked for details the reporter had already given (same Tomcat, HTTPS, NIO2), so a second reproduction is queued. The board no longer says a maintainer chose spring-ai PR #6932. The luxury trap article is written, with a Java example I ran (retry without a key charged twice, with a key once), and the site build passed.
- Confidence: all six comments were read live in a browser and match the drafts. The article's Sapiens points are Miguel's understanding, marked as unchecked in the text. The code example is a toy run on one machine. The video, the book and the two laws were discussed from Miguel's notes and my own recollection, not checked against the sources.

## 2026-10-15 (reflection piece, cold recall test, MCP study, PostHog, Substack, supabase-kt reply)

- Source: Miguel's early morning reflection on thoughts he cannot switch off and on dimming his own light; his evening message with the cold answers to the four restudy questions, a shift of the restudy toward MCP and agents, PostHog analytics and Substack publishing for the site, and his Sapiens notes on the imagined order; then the maintainer's reply on supabase-kt #415 and a check of what was pushed.
- Updated: `projects/open-source.md`, `backlog.md`, `MASTER_CONTEXT.md`, `SYNC_LOG.md`, `journal/entries/2026-10-15.md` (new). Already pushed on 2026-10-15: `site/philosophy/you-cannot-stop-what-arrives.md`, `site/illustrations/you-cannot-stop-what-arrives.svg`, one new scene in `site/tools/illustrations.py` (6428752); the Substack script, converter, tests, `docs/substack-setup.md` and `scripts/substack-posted.json` (9ed95a9, d3a8c67, 9a9671c). In `miguel-site`: PostHog analytics (pull request #2, a1f7bed).
- What moved: the article was written with code from `SettlementService`, credited to the Marvel series VisionQuest, and published. The cold test on the concurrency fixes found no recall; the one answered question had the right idea (something resolves the uncertainty) and the wrong mechanism (a crash leaves the settlement PENDING, and the stale-pending sweep finalizes it as UNKNOWN, not reconciliation). All 10 philosophy and tech articles are on Substack, posted with no email. PostHog is live on the site without a consent banner, a choice Miguel made after reading the design stage; the banner and a privacy page are still to build. The supabase-kt maintainer answered all five design questions; the answers leave the core's targets, the module name and path, and the start time open, and a follow-up is drafted.
- Confidence: the engine facts come from `SettlementService`, `docs/backend.md`, `docs/reconciliation.md` and `PROJECT.md` on `dev` at 38a92c9. The Substack and PostHog results come from `docs/substack-setup.md` and the text of `miguel-site` pull request #2, read on GitHub; I did not run either. A confirmation of events in PostHog Live events from a real browser is still pending. The maintainer's reply was read on the issue page. The Sapiens points are Miguel's reading, and the discussion of them is Claude's, unchecked against the book.

## 2026-10-16 (repo check, java-sdk #882 outcome, rule files, draft article)

- Source: Miguel's afternoon message with photos of a handwritten list of 59 backend concepts, his notes on slowing down during hype, the eight failure modes and the feeling of having so much to do that you do nothing, and the java-sdk #882 close. Then his correction: the aim of a comment is to solve the reporter's problem, and no follow-up drafts are written ahead of a thread.
- Updated: `docs/open-source-process.md`, `docs/agent-practices.md`, `projects/open-source.md`, `backlog.md`, `MASTER_CONTEXT.md`, `SYNC_LOG.md`, `CLAUDE.md`. New: `docs/understanding-first.md`, `docs/engineering-concerns.md`, `site/philosophy/stay-close-behind-the-code.md` (draft: true), `site/illustrations/stay-close-behind-the-code.svg`, `journal/entries/2026-10-16.md`. Changed: `site/tools/illustrations.py` (one new scene).
- What moved: all four repos checked by browser: UMWAYI main 2c66bc0, miguel-site main a1f7bed, Invoice-Financing dev 38a92c9, routine-machine main 7033d01. supabase-kt #415 has no reply to Miguel's 2026-10-15 follow-up. java-sdk #882 closed by the reporter. Dated follow-ups for all six issues are cancelled. The draft article uses real code (`LedgerConsistencyService.verify`, the `mvnw` script from commit efa8177 and its fix fefbc31). A prompt for the routine machine was handed over separately.
- Confidence: repo heads were read on GitHub pages, not by git. The site build passed with the draft in place. The article's claims about hype are Miguel's notes, not checked against a source. The #882 comparison is from the issue page and my own results table; the `text/plain` difference is unexplained and untested. I did not run the ledger check code for the article.
## 2026-10-19 (concepts 60 to 111, the cycle, routine-machine check, RSS page)

- Source: Miguel's morning message: photos of concepts 60 to 111, the cycle (understand things as they are, then let AI code what is needed, weigh consequences), a request to recheck routine-machine before updating its prompt, observability, API docs, product analytics, the repository standard, the investor blueprint PDF and his investor pack, and the RSS link on the site.
- Updated: `docs/engineering-concerns.md`, `docs/understanding-first.md`, `docs/agent-practices.md`, `site/philosophy/stay-close-behind-the-code.md`, `projects/routine-machine.md`, `MASTER_CONTEXT.md`, `backlog.md`, `SYNC_LOG.md`. New: `journal/entries/2026-10-19.md`.
- What moved: the concerns list now has 111 entries. The understanding-first rules and the draft article carry the cycle. Routine-machine was read on Miguel's machine: Phases 10 to 12 exist on branches, Phase 9 is on `main`. One security gap found and verified: most user-scoped routes take the user id from the request, not the session. The routine-machine prompt was rewritten to start from that state. A plain `/rss/` page was built for `miguel-site` and checked in Chromium.
- Confidence: repo state read with git on Miguel's machine and in a fresh clone. The security gap is read from `SecurityConfig`, `GranaryController` and `OrganisationController`; I did not call the endpoints. The RSS fix was built and checked in Chromium against a local server, not on GitHub Pages. The Chrome XSLT dates come from Chrome's own developer page.
## 2026-10-26 (confirm pushes, journal gaps, Sapiens notes, two articles)

- Source: Miguel's messages of 2026-10-26 12:13 and 13:44: confirm pushes and update the hub; journal the work using commit dates; publish the draft article; CLAUDE.md sections now pushed; keep PostHog and Ezra in the public hub files; leave `site/projects/routine-machine.md` as deployed; journal his Sapiens notes of 10-17 and 10-20/21; write an article on the hub as his first agentic system.
- Updated: `projects/routine-machine.md`, `site/philosophy/stay-close-behind-the-code.md` (`draft: false`, date 2026-10-26), `MASTER_CONTEXT.md`, `backlog.md`, `SYNC_LOG.md`, `site/tools/illustrations.py` (one new scene), `site/tech/my-first-agentic-system-is-a-folder.md`, `site/illustrations/my-first-agentic-system-is-a-folder.svg`, journal entries for 2026-10-17, 10-18, 10-20, 10-21, 10-25 and 10-26 (10-17, 10-20 and 10-21 carry the Sapiens notes).
- What moved: heads checked by clone: UMWAYI main 1282a25, miguel-site main 394230b, routine-machine main da5640f, Invoice-Financing dev 38a92c9. Phases 9 to 12 and the hardening work are on routine-machine `main`. The 2026-10-19 hub file for Routine Machine had landed in `site/projects/`; the hub file is corrected, the site page is left as deployed by decision. Days 10-22, 10-23 and 10-24 have no commits and no notes, so no entries.
- Confidence: repo state read from fresh clones. Journal entries for 10-17, 10-18, 10-21, 10-25 and 10-26 are rebuilt from commits plus Miguel's own notes; feelings are not known except where he stated them. The article's facts come from the repository files (dates, counts, the 15-minute poll from `docs/hub-sync.md`); I did not run hub-sync. The DNA figure is general knowledge, not checked against the book. The site build passed with both articles (31 pages). The Substack posts are not made.
## 2026-10-26 (afternoon: Routine Machine brief, strategy update, queue, pruning list, first hire)

- Source: Miguel's messages of 15:20 to 15:25: the consolidated brief, the operating plan, the IPO and private AI guide, the strategy update of 2026-10-20 (attached after a missing-file notice), a photo of an agents folder, and the instruction to include the creative director in the plan and financials.
- Updated: `MASTER_CONTEXT.md` (queue and approval rules, spokes), `backlog.md` (70 open lines marked `[>]` with queue ids, header note), `projects/routine-machine.md` (direction under review), `journal/entries/2026-10-26.md`, `SYNC_LOG.md`. New: `queue.md`, `docs/pruning-candidates.md`.
- Handed over outside the repo: a Claude Code prompt (stage 1 reads and reports), a plan insert on the first hire, and a financials workbook. The last two hold private figures and stay local.
- What moved: the open backlog is now a queue with decisions D-1 to D-8, 23 brief tasks and 8 pivot tasks. A pruning list of 15 candidates waits for approval. Seven backlog lines are proposed to close, each with evidence; none is closed.
- Confidence: the PDFs were read in full. The code facts (no `.claude` folders, UserRole values, Tailwind 4.3.3, 31,067-word PROJECT.md, identical doc copies) were read from clones of 2026-10-26, not run. The Tailwind cursor cause is unverified. The workbook recalculates with no errors and was tested with sample inputs; the sample inputs are not saved in it.
## 2026-10-26 (evening: confirm pushes, investor pack updated on the device)

- Source: Miguel's message of 16:54 and 16:57: confirm the pushes; update the investor pack in `routine-machine/investor-pack` directly; the same for the design reference later.
- Updated: `queue.md`, `SYNC_LOG.md`, `journal/entries/2026-10-26.md`. Updated on Miguel's machine, not in any repository (the folder is git-ignored): `00`, `01`, `02`, `03`, `05`, `06`, `09`, `11` and `12` in `investor-pack/`. New there: `13-strategy-update-2026-10-20.md`, `14-team-update-first-hire.docx`, `06-first-hire-financials.xlsx`.
- What moved: UMWAYI `main` at 7f78b0f holds the queue update, identical to what was handed over. routine-machine `main` is still da5640f. PR #10 (Prompt 8 stage 1 reports) merged into `access-control-per-user-scope`, so `docs/fixes/` is not on `main`. The pack now says all twelve phases are on `main`, every personal route reads the user from the signed token, and the stage 1 tenancy findings are open. Files that depend on the direction decision carry a banner and are not rewritten.
- Confidence: pack facts come from the repository files and the stage 1 reports as merged on the branch. The reports' test run (70 tests) is theirs; I did not run it. The direction rewrite is not done because D-1 and D-2 are open. PDFs and slides are not regenerated. `04`, `07`, `08` and `10` were read for headings only and not changed.

## 2026-10-26 (pruning executed, nothing deleted)

- Source: Miguel's approval ("lets go with your recommendation") of the pruning list.
- Updated: `MASTER_CONTEXT.md`, `CLAUDE.md`, `projects/routine-machine.md`, `docs/agent-practices.md`, `backlog.md`, `SYNC_LOG.md`, `queue.md`, `docs/pruning-candidates.md`; new `archive/` with `README.md`, `INDEX.md`, `verify.py` and the moved text. In routine-machine: `PROJECT.md`, `docs/status-log.md` (new) and the files that pointed at the status log.
- What moved: 11 archive entries, A-001 to A-011, about 38,000 words, each with a checksum that `archive/verify.py` rechecks. MASTER_CONTEXT.md went from 3,464 to about 2,450 words.
- Not moved: P-10, P-11, P-12. P-04 moved fewer rules than listed because the README lacks parts of the others.

## 2026-10-26 (night: Meta hackathon joined, plan rebuilt)

- Source: Miguel joined the Meta Global AI Developer Hackathon and sent a 101 page plan, the event links and four agent guides.
- Updated: new `projects/hackathon.md`; `queue.md` (D-9 to D-13, section K); `MASTER_CONTEXT.md` (spokes row); `journal/entries/2026-10-26.md`. New repository files delivered separately as `umwayi-rm/`.
- What moved: the event pages need a login, so Miguel signed in and the guide and waiver were read. The plan was split into nine files (one was in the PDF twice), chat commentary was removed and kept, and the originals were archived. The employer pivot was dropped because the anti-project list names a job application screener and personality analyzers, and because new work only rules out reusing Routine Machine code.
- Not done: no code, no credits requested, nothing pushed. The agent guides were read as the four links gave them; the gerred series was read from its index page only.

## 2026-10-27 (early morning: the brain question, research and an article)

- Source: Miguel's message returning to why the hub exists and asking whether a curated model identity, rules and archive is a better brain, and whether it belongs in the hackathon.
- Updated: `journal/entries/2026-10-27.md` (new); `projects/hackathon.md` (direction under review); `queue.md` (D-14); `site/tech/a-folder-is-not-a-brain-until-you-measure-it.md` and its illustration (new, `draft: true`); `site/tools/illustrations.py` (new scene).
- What moved: ten sources were read, mostly abstracts and summaries, and three review lenses were run. The site builds with the article set to publish (32 pages) and with it held as a draft. The human-memory sources were abstracts only.
- Not done: no direction picked; the repository plan files were not changed; the article takeaways are a draft for Miguel to correct; the article avoids company names; nothing pushed.


## 2026-10-27 (06:22: savings-group agent chosen, repo and article updated)

- Source: Miguel's message choosing the savings-group agent, with his ideas as measured engineering inside it, and asking to update the repo and name the model and event in the article.
- Updated: `queue.md` (D-14 and D-13 answered, K-04 reworded, K-05 added); `projects/hackathon.md` (direction chosen); `MASTER_CONTEXT.md` (Hackathon row; one site-rule exception); `journal/entries/2026-10-27.md` (addendum); `site/tech/a-folder-is-not-a-brain-until-you-measure-it.md` (names Muse Spark Open and the event, adds where the test lives; still `draft: true`). New repository files delivered separately as `umwayi-rm/` plan v3, with plan v2 archived in `docs/archive/2026-10-26-plan-v2/`.
- What moved: the repo plan, rules, agent design, API contract, demo script and submission text now describe the savings-group agent. A new `docs/experiments.md` holds the test protocol, written before any run.
- Not done: no code, no credits requested, nothing pushed. Chama sources were read from public pages on 2026-10-27; exact URLs are not recorded in the repo file yet. The article takeaways are still a draft for Miguel to correct.

## 2026-11-02 (notes consolidated, plans written, journals drafted)

- Source: Miguel's notes of 27 Oct to 2 Nov and his request to consolidate them, scan projects, plan an AI operating system, a Steward agent and a social agent, and draft the journals from git history.
- Updated: `docs/agent-principles.md` and `docs/agent-principles-map.md` (new); `docs/plans/` (new, six files); `journal/entries/2026-10-28.md` to `2026-11-02.md` (new drafts) and `2026-10-27.md` (addendum); `journal/weekly-summaries/raw-notes-2026-10-27-to-2026-11-02.md` (new, byte for byte copy of the notes); `queue.md` (D-15 to D-18, section L); `MASTER_CONTEXT.md`; `CLAUDE.md`; `projects/hackathon.md`.
- What moved: every non empty line of the notes is mapped to a destination; the check found none unmapped. Commit counts come from git history, not from reading each diff.
- Not done: nothing pushed; work repositories not read (list only); the Routine Machine landing page has no commit and was not started; the work repository inventory file was not written; feelings in the journals are marked not recorded.


## 2026-11-04 (progress tracker, three article drafts, AI OS section 10)

- Source: Miguel's request to track commits and pull requests, draft articles from his long notes (verdict versus curiosity, the vicious cycle, the Musk quotes), and add a budget governor and task queue built on anyone's Claude Code.
- Added: `scripts/progress.py`, `progress/` (README, repos list, digests for 26 Oct to 1 Nov and 2 to 8 Nov), `.github/workflows/progress.yml`; three drafts in `site/philosophy/` (draft: true); `docs/plans/ai-operating-system.md` section 10 and two layer rows; queue rows D-18a and D-27.
- Checked: progress script run against fresh clones of five public repos; site builds with the drafts switched on; claude-code-guide agent checked Claude Code docs; three council lenses on the plan (Opus, Sonnet, Haiku) and one on the articles (Sonnet), all Claude models reading my brief.
- Not done: work repositories not tracked (needs a private repos file and his work login); nothing pushed; the weekly workflow has not run in GitHub; no illustrations for the three articles; Musk gym detail unverified.

## 2026-11-05 (hackathon status brought up to date)

- Source: Miguel asking to update the hub from the recent conversation and the GitHub commits, then to read the whole hub before deciding what to change.
- Updated: projects/hackathon.md (status, open decisions and questions, results, known issues), MASTER_CONTEXT.md (date and Hackathon row), queue.md (D-11, D-12, K-02, K-03, K-05, L-04), SYNC_LOG.md.
- What moved: the hub's hackathon state stopped at Nov 2. Since then the repository merged pull requests #20 to #27 (both Baseten key spellings, Vercel deploy, finding labels, the 2000 token cap, purge-safe entries trigger, claim check fixes, demo video link, walkthrough tour). The counted results are written into the project file with their sources: H1 three seeds null, H2 seed 7 null with the rescored figures. The Lab page charts raw H2 files and the pitch uses the rescore; this is recorded as a known difference, not an error in the pitch. A correction: an earlier reply on 2026-11-05 said the pitch H2 figures were wrong; they match the analysis file.
- Not done: no journal entries for 11-03 to 11-05 (H-029 stays open); no progress digest for 11-02 to 11-08; submission status is left as [fill in]; K-01, K-04 and L-01 not changed.
- Confidence: the commit list, PR #27 and docs/hackathon-log.md were read on GitHub pages in a browser on 2026-11-05; nothing was run. The 2:43 video, the Kiptoo mishearing and the 500 on bad audio come from the working session, not from the repository. Raw file text was read through the browser in pieces; check the diff before committing.

## 2026-11-05 (evening: Founding.dev plan, CMU program, Kiro trajectory, Sapiens draft)

- Source: Miguel asking to use the signed-in browser for the CMU application, Kiro and the Founding.dev hackathon, then to update the hub and hand over a downloadable folder.
- Added: `docs/plans/founding-dev-landing-page.md`; `projects/founding-dev-hackathon.md`; `site/philosophy/one-mind-or-many.md` (draft: true) and `site/illustrations/one-mind-or-many.svg`; section 11 of `docs/plans/ai-operating-system.md`.
- Updated: `projects/cmu-masters.md` (program, status, open items); `queue.md` (H-002 answered, D-28 and D-29 added); `MASTER_CONTEXT.md` (date, CMU row, Founding.dev row); `docs/plans/README.md` (row); `site/tools/illustrations.py` (one scene).
- What moved: the CMU application is entered up to the items only Miguel can supply. The Founding.dev page is planned and not built. Kiro is on the Free plan with a credit request made by Miguel and no grant visible.
- Checked: the Founding.dev hackathon page and the Kiro account page were read in the signed-in browser on 2026-11-05. The new illustration was rendered and looked at.
- Not done: nothing pushed; no journal entries for 11-03 to 11-05; the Sapiens article rests on a record of Miguel's points, not his original notes or the book; Kiroween dates not re-confirmed; the credit grants are unconfirmed.
- Later the same day: Miguel answered 14 queue items. D-5, D-6, D-27, D-28, D-29 recorded; D-7 partly (agreed 60%, caps still missing); H-009, H-010, H-042, H-057 closed; H-044 and H-045 decided, actions not done; K-04 recorded as not asked. D-27 now says the budget governor is built, so plan section 11 no longer defers it.

## 2026-11-09 (Kiroween progress, appearance versus reality, Sapiens notes)

- Source: Miguel asking to check the state of Umwayi, publish "Appearance versus reality" (held), update the hackathon progress and record his notes on money from Sapiens.
- Added: `projects/kiroween.md`; `journal/entries/2026-11-09.md` (private).
- Changed: queue.md (D-30 to D-32, two human tasks); MASTER_CONTEXT.md (date, Kiroween row); `projects/founding-dev-hackathon.md` (status line). Not changed: `site/philosophy/appearance-versus-reality.md` stays a draft until Miguel confirms the publish and the cross-post behaviour.
- What moved: umwayi-os main is 5910c01 with 22 merged pull requests and 854 tests; the Claude Code ACP chat is merged; the subscription-first spec is merged and its build has started.
- Checked: umwayi-os state read from the repository on 2026-11-09. The article text was not changed.
- Not done: the hub itself was not re-read after 2026-11-05; no journal entries for 11-06 to 11-08; no progress digest for 11-09 to 11-15.

## 2026-11-09 (journal rule and backfill)

- Source: Miguel asking to add updates for the hub as a rule, and to add missing journal entries from commits when no other data is given, otherwise from all data provided.
- Added: `docs/core-rules.md` section 4 "Is the journal complete?"; a rule in `MASTER_CONTEXT.md`; `journal/entries/2026-11-05.md` (private); `docs/plans/founding-dev-linkedin-post.md` (the LinkedIn post and the hackathon rules that decide it); the draft article `site/tech/building-a-landing-page-on-founding-dev.md` with its illustration `site/illustrations/building-a-landing-page-on-founding-dev.svg` and a new scene in `site/tools/illustrations.py`.
- What moved: the journal had no entry for 2026-11-05 and 2026-11-06. 11-05 was built from the hub commits, the sync log and the queue changes. 11-06 has no commits and no notes, so it has no entry.
- Not done: no entry for 11-06; the 11-09 entry was not changed and does not cover the evening work (umwayi-os pull requests 23 to 27, the Founding.dev page update).
- Checked: the site build ran with the draft article in place (38 pages built). A draft page is built at its direct URL but is not listed and not in the feed. The illustration was rendered and looked at.

## 2026-11-11 (hub update: umwayi-os layers 11 to 12, interface and layer 13 decisions)

- Source: Miguel asking to update the hub after the UI.1 review, the interface look change and the layer 13 decisions.
- Added: `journal/entries/2026-11-10.md` and `journal/entries/2026-11-11.md` (private, built from the umwayi-os merge history and the session; no other notes); queue.md D-33 to D-38.
- Changed: `projects/kiroween.md` (status table, schedule, open items); `MASTER_CONTEXT.md` (date and Kiroween row).
- What moved: umwayi-os main is 5cd03a8 with 38 merged pull requests; layer 11, the hash chain, the budget governor, the whole-system test, the security scan and the interface spec merged on Nov 10; the interface look changed on Nov 11; layer 13 scope decided.
- Checked: pull request list and merge times read from the umwayi-os repository; the Notion decisions log was updated the same day.
- Not done: no entry for 2026-11-06 (no commits, no notes); the 11-09 entry was not changed; nothing pushed; no progress digest for 11-09 to 11-15; the 11-11 entry will need the end of day.

## 2026-11-12 (Frankenstein direction, public profiles, article, LinkedIn post)

- Source: Miguel's direction message of 2026-11-12 and his answers to the open decisions; then asking for the hub update, a zip, and a LinkedIn post for the article.
- Added: `journal/entries/2026-11-12.md` (private); `site/tech/stitching-a-chimera-with-kiro.md` (draft: true); `docs/plans/kiroween-linkedin-post.md`; queue.md D-39 to D-45.
- Changed: `projects/kiroween.md` (category Frankenstein, the 15 workstreams, bonus prize conditions); `MASTER_CONTEXT.md` (date and Kiroween row).
- What moved: umwayi-os main is c642436 (CI.1, PR 59, merged); UI.7 (PR 58) is in review with the answers in D-45; the OpenCode session started 10.47; the umwayi-os repository About and topics, the GitHub profile bio and the Devpost profile bio were set; the Devpost project draft was saved and not submitted.
- Checked: the Kiroween rules page for the Social Blitz and Blog prize conditions; the article builds in `miguel-site` (40 pages) with the draft in place; no em dashes in the new files.
- Not done: nothing pushed; the article stays a draft until Miguel sets `draft: false`; no entry for 2026-11-06; the Notion hub was updated separately.

## 2026-11-12 evening (guide and executor system, five merges, issues log, W16 to W20)

- Source: the session of 2026-11-12 after the direction message: Miguel's merge words, rules and answers.
- Added: `docs/plans/guide-executor-system.md`, `docs/plans/kiro-crew-lessons.md`, `docs/plans/kiro-issues-and-solutions.md` (24 issues, 4 unsolved items as tasks), `docs/plans/w20-faster-ci-packet.md`; queue.md D-46 to D-51.
- Changed: `projects/kiroween.md` (progress of 2026-11-12, W16 to W20, main a7d73e8, 2,171 tests); `MASTER_CONTEXT.md` Kiroween row; `journal/entries/2026-11-12.md` (the later events).
- What moved: umwayi-os main is a7d73e8 (PR 58, 61, 62, 63, 64 merged on 2026-11-12, each after the guide's own review); W1 (PR 65, conflict being fixed), OpenCode 10.48 and W9.9 are the three running sessions; W20 added and waits for those three.
- Checked: PR 64 was smoke tested live (token, Host, Origin, CORS, kill switch, loopback bind) before merge; GitHub CI 4 of 4 on the merged head; no em dashes in the new hub files.
- Not done: nothing pushed (Miguel applies the zip); the hub zip v3 replaces v2; the journal entry covers the day to 21:10 Nairobi only.

## 2026-11-13 (20 merges, W19 and W9 core, CI article)

- Source: the session of 2026-11-13: Miguel's merge words and answers, then asking for the hub update with a tech article on the CI time reduction.
- Added: `journal/entries/2026-11-13.md` (private); `site/tech/the-ci-wait-halved.md` (draft: true) with `site/illustrations/the-ci-wait-halved.svg` and its scene in `site/tools/illustrations.py`; queue.md D-52 to D-55.
- Changed: `projects/kiroween.md` (header, progress of 2026-11-13); `MASTER_CONTEXT.md` (date and Kiroween row). The files of the evening update of 2026-11-12 are in this zip too, so it replaces zip v3.
- What moved: umwayi-os main is 00b28cb (PR 89); the W19 guided flow parts, the frontier practices tracker, W9.1 to W9.6 and the rest of W6 and OpenCode merged; W9.6b, a read only progress page and W9.7 started at 14:20 Nairobi.
- Checked: the merge list was read from the umwayi-os git history and the run times from the GitHub Actions page; the article builds in `miguel-site` (41 pages) with the draft in place; the illustration was rendered and looked at; the article page was loaded at phone width and the diagrams fit; no em dashes in the new files.
- Not done: nothing pushed (Miguel applies the zip); both articles stay drafts; no entry for 2026-11-06; the journal entry covers the day to about 15:30 Nairobi; I did not measure total runner minutes; the slower CI runs (13 to 22 minutes) wait for a free runner when runs overlap, which Miguel checked on GitHub; the Notion hub was updated separately.

## 2026-11-13 (ten articles on the parts of umwayi-os)

- Source: Miguel's request of 2026-11-13 for articles on the worktree, the budget governor, the rules library and every other part of umwayi-os, with related LinkedIn posts and his hashtag set.
- Added: ten drafts in `site/tech/` (the rules gate, the logbook, the budget governor, one task one worktree, the guidance library, the adapters, generated docs parts, the concerns record and stall checks, corrections and graded autonomy, schedules and the local server) with ten scenes in `site/tools/illustrations.py` and their SVGs; eleven post drafts in `docs/plans/` (one for each new article and one for the CI article).
- Changed: hashtags of `the-ci-wait-halved.md` and `stitching-a-chimera-with-kiro.md` now use his set; the CI article front matter names its post file. The zip replaces the earlier zip of the same day.
- Checked: each claim was read against the umwayi-os docs of main after PR 91; the site builds in `miguel-site` (51 pages); the ten illustrations were rendered and looked at; no em dashes, no listed words, diagrams at most 40 characters wide, and every article ends with "What I took from it".
- Not done: nothing pushed (Miguel applies the zip); all articles stay `draft: true`; the memory layer and the archive have no article of their own; the rules library toggle design is written as a design, not as built; the numbers (111 concerns, 31 guidance entries, 18 git lists) come from the repo files, not from a new run.

## 2026-11-13 (readiness plan and two projects to judge)

- Source: Miguel's requests of 2026-11-13 for the OS to be ready for testers and for two projects to judge, one by Claude and one by him.
- Added: `docs/plans/readiness-and-assessment-plan.md`.
- Checked: the status and the task list were read from umwayi-os main 68e827e on 2026-11-13.
- Not done: nothing pushed (Miguel applies the zip); the two projects are not confirmed; W25 and W26 are not on the umwayi-os checklist yet.

## 2026-11-15 (hub update v5: two journal entries, real agent runs, what umwayi-os is and is not, articles checked)

- Source: the session of 2026-11-14 and 2026-11-15: Miguel's merge words and answers, the test run feedback of the video pack v2 (file 07, with the real agent runs), and his request of 2026-11-15 for a zip with every missing update and the articles checked for current data.
- Added: `journal/entries/2026-11-14.md` and `journal/entries/2026-11-15.md` (private; the second covers the day to about 10:00 Nairobi); `docs/plans/umwayi-os-what-it-is-and-roadmap.md`.
- Changed: `projects/kiroween.md` (status date, what it is and is not, progress of Nov 13 afternoon to Nov 15, two open lines); `MASTER_CONTEXT.md` (date line and the Kiroween row); `queue.md` (D-56 to D-63); `docs/plans/readiness-and-assessment-plan.md` (update of 2026-11-15); `docs/plans/kiro-issues-and-solutions.md` (issues 25 to 30).
- Articles changed for data: `site/tech/reserve-before-you-spend.md` and `site/tech/one-gate-three-tools.md` (the line that said no real run had happened now reports the real runs and the cost report fault); `site/tech/a-flaky-test-showed-a-real-bug.md` (test count, real runs, the plan list that was already done); `site/tech/stitching-a-chimera-with-kiro.md` (test count, CI versions, who merges, pull request number 108, OpenCode chat, goal orchestration and pages now built, what it is not); `site/tech/the-ci-wait-halved.md` (a dated update section; this article is published, so the change goes live on the next site build).
- Articles checked and left as they are: the 31 guidance entries (4 enforce, 26 advise, 1 owner), the 111 concerns (18, 69, 24) and the 18 git argument lists were counted again on umwayi-os main 8bf7777 and still hold. The logbook, rules gate, trust, docs parts and timer and web page articles describe code that did not change since they were checked on 2026-11-13.
- What moved: umwayi-os main is 8bf7777 (PR 101); pull requests 90 to 106 and 108 merged, 107 is open; W9 goal orchestration is merged through W9.10; first real runs of Claude Code, OpenCode and Kiro on 2026-11-15; tasks W28 to W46 exist or are queued.
- Checked: the merge list and times were read from the umwayi-os git history; 3,763 Python tests is a count by test discovery on main 8bf7777, not a CI number; the progress page figure (278 done, 46 open) was read from a page built from that main; no em dashes in any file of the zip; each changed file was made from the live file of the hub at 0f82d62.
- Not done: nothing pushed (Miguel applies the zip); the site build in `miguel-site` was not run with these files (front matter was not touched in any article); no new illustration; `site/now.md` and `site/projects/umwayi.md` still carry the date 2026-09-23 and were left alone; the LinkedIn post drafts were not re-read; the real run results come from the test run feedback file, not from a run by the guide; the budget numbers in `reserve-before-you-spend.md` and the token facts in the timer and web page article were not counted again; file 07 of the video pack is not in the hub because it shows a home folder path; the Notion hub page was updated separately.


## 2026-11-15 (afternoon, v6)

- What moved: decisions D-64 to D-69 (CI first, model routing, signature and logo, adoption, merge 110 and 111, analytics open); tasks W47 to W52 queued (not yet in the umwayi-os tasks.md; a builder pull request carries them); PR 109 (W39) merged as ea574e3; 110 and 111 waiting on CI.
- New files: docs/plans/claude-code-owner-tasks-2026-11-15.md (a prompt for Claude Code to do the repo chores and report), docs/plans/kiroween-submission-checklist.md (form items, dates, the two licence checks, Vercel state).
- Facts read on 2026-11-15: Kiro credit requests close Dec 1 12:00 Pacific (23:00 Nairobi); submission closes Dec 4 14:00 Pacific (Dec 5 01:00 Nairobi); the form needs a demo URL, a public YouTube video under 3 minutes, a /.kiro folder, an open source licence in About; Vercel is on Hobby with one project (umwayi-rm) and two factor authentication off.
- Not done: Reddit could not be read (blocked in this browser), so the idea check rests on blogs and one public project; nothing pushed; the site build was not run; the licence texts themselves were not read, only public summaries.

## 2026-11-15 (evening, v7)

- Source: Miguel's replies at 16:10, 16:40, 17:01 and 17:12.
- Updated: `queue.md` (D-69 answered; D-70 to D-75 added), `journal/entries/2026-11-15.md` (evening addendum), `site/now.md` and `site/projects/umwayi.md` (dates).
- What moved: Kiro credits are already in use, so the credit request is done and off the list. The public hub is intended. W53 (tester run capture) is approved as a design. The ruleset on umwayi-os main is active. Merged on umwayi-os: 110 (0c5125d), 111 (726a1fa), 114 W28 login wizard (2c86df9). 112 (W30) and 113 (W47a) wait for `merge_main` because main moved.

## 2026-11-16 (morning, v8)

- Source: Miguel's request of 2026-11-16 10:27 for hub zip v8 and the Notion update.
- Updated: `queue.md` (D-76 to D-79), `journal/entries/2026-11-15.md` (night addendum), `site/now.md` and `site/projects/umwayi.md` (dates). New: `journal/entries/2026-11-16.md`.
- What moved: umwayi-os main is f0163d1. Merged since v7 (17:15 on Nov 15): 112 to 129 except 114, which was already in v7. In order: 112 f3a2194, 113 1be308a, 115 956b214, 117 11b157b, 116 f6abc1c, 119 295c800, 120 67f0661, 121 e55e817, 124 9dd7319, 118 4603426, 122 4c26166, 125 7a656cc, 123 5920edd, 126 ae9585a, 127 87957e8, 128 1bfdb55, 129 f0163d1. The first real goal run (W9.11) gave tasks W54 to W59; W54 is a design note, W55a, W55b, W56, W57, W58a and W59 are merged. W44 `umwayi up` and the W52 story guide are merged. W51 rest is on a branch, no pull request.
- Checked: merge shas and times were read from the umwayi-os first-parent history on 2026-11-16; the decision rows come from the project docs and the owner's messages of that night; no em dashes in any file of the zip.
- Not done: nothing pushed (Miguel applies the zip); `MASTER_CONTEXT.md` and `projects/kiroween.md` were not changed (they were last changed in v6); the five articles checked in v5 were not read again against the new main, so the stitching article still gives the numbers of Nov 15 (for example 108 as the latest pull request); the site build was not run; the video pack and the test recordings are not in the hub because they show a home folder path.

## 2026-11-16 13:50 (hub zip v9)
- Corrected the runtime view in projects/kiroween.md and MASTER_CONTEXT.md: umwayi-os runs by itself with its internal supervisor; the outside guide and the Kiro web tabs are build time only. Dates are guidelines.
- New docs/plans/umwayi-os-what-it-is-and-roadmap.md (Part 3 scope map as an AI operating system for AI agents) and docs/plans/umwayi-os-task-queue-2026-11-16.md (promoted queue, audit fixes E1 to E9).
- umwayi-os main b247b66, pull requests up to 134 merged, 135 open.

## 2026-11-16 14:25 (hub zip v10, replaces v9)
- New docs/plans/umwayi-narrative-2026-11-16.md: the owner's spine (OS before agents, governed apps, rules in a gate not in memory, a separate checker), claims we can make and hold back, outside evidence (Felony Bench, agentjacking through Sentry MCP), script changes.
- Queue: security and gap designs W67 to W73 (threat model, untrusted content, network and credentials, shared memory poisoning and app supply chain, operations, connectors, independent verification) and the free integrations plan F7a (Vercel Hobby, owner's free backend host to confirm, email, free push, GitHub free features, OSV, local models).
- Decision to confirm: the real backend stays local; a public demo is the static pages plus a read only demo backend.

## 2026-11-16 14:45 (hub zip v11, replaces v10)
- Backend data store corrected to Neon (serverless Postgres, free plan limits as of Nov 16). umwayi serve stays local; multi user shared mode is W74, later, off by default.
- Narrative: deterministic means same rules, same decision, not deterministic output; role separation by model family (W73); handoff notes per task do not make an agent obey (W42, F13); Google sign in is identity only.
- Voice script v2 applied in the video pack on the Mac (V1 rewritten, V12 added), with backups in pre-narrative-2026-11-16/.

## 2026-11-23 08:40 (hub zip v12, replaces v11)

- Source: Miguel's request of 2026-11-23 08:30 to update the hub and Notion and read the pending items from the task queue.
- Updated: `queue.md` (D-80 to D-87), new `docs/plans/umwayi-os-task-queue-2026-11-23.md`.
- What moved: umwayi-os PRs 159 to 181 are merged (rounds 4 and 5): W78 steps 1A, 1B, 2 and 3, the guidance items, W9.13 OpenCode as a goal helper (fake only), the default timeout of 60 minutes, the guard count fix, and the honesty pass. Open: 182 (W41 B1), 183 (W41 C2), 184 (W49 record, no key); all three stop for the owner. The decision rows come from the project docs and the owner's messages of Nov 17 to Nov 23. The Medium essay "The Kernel and Policy" was read in full and reviewed by a council of three models: it does not disprove umwayi-os, and it gave tasks N1 to N7.
- Checked: PR numbers and merge state were read from GitHub on 2026-11-23 08:40; no em dashes in the added text.
- Not done: nothing pushed (Claude Code commits the files on a branch; do not commit `.claude/`); `site/now.md` and `site/projects/umwayi.md` dates were not changed because their text did not change; the encrypted journal was not touched; `MASTER_CONTEXT.md` and `projects/kiroween.md` were not changed since v9; the status rows PR 135 to 158 are not itemised here (see `docs/status-log.md` in umwayi-os).

## 2026-11-23 16:30 (hub zip v13, replaces v12)

- Source: Miguel's request of 2026-11-23 16:24 to update the hub and Notion, then review and merge PR 193.
- Updated: `queue.md` (D-88 to D-92), `docs/plans/umwayi-os-task-queue-2026-11-23.md` (update section).
- What moved: umwayi-os PRs 183 to 193 merged, none open; delegation rule; Muse route on free credits (public work only); the governor's purpose and goal shares.
- Checked: PR state read from GitHub on 2026-11-23; no em dashes in the added text; no card number, balance or key in the added text.
- Not done: nothing pushed. The git remote URL holds a token (reported earlier); revoke it first, reset the remote to the plain https address, then push. Do not commit `.claude/`. `MASTER_CONTEXT.md`, `projects/kiroween.md`, the journal and the site were not changed.

- Source: Miguel's request of 2026-11-24 13:27 (merge 216, one PR at a time, free credits accepted, tick 10.51, PR watch every 15 minutes).
- Updated: `queue.md` (D-93 to D-95), `docs/plans/umwayi-os-queue-2026-11-24.md` (new, public copy of the PR queue).
- Not done: nothing committed or pushed.
- 2026-11-24 23:2x: queue public copy refreshed to PRs 200 to 234 (uncommitted).
- 2026-11-25 11:3x: queue public copy refreshed to PRs 200 to 245; next steps now put the first real enforced run ahead of 2027 (uncommitted).
- 2026-11-25 14:3x: queue public copy refreshed to PRs 200 to 251; committed and pushed on the owner's word (not committed: .claude/, the MCP bridge brief pdf, site/tech/mcp-the-bridge.md).

## 2026-12-08 (umwayi-os becomes the main project on the site)

- Source: the owner's request of 2026-12-08 00:36, relayed by the guide (G-0140, G-0141, SITE-UPDATE-2026-12-08.md), and the owner's decisions of 2026-12-07.
- Updated: `site/projects/umwayi-os.md` (new), `site/now.md` (building line), `site/projects/umwayi.md` (one line pointing to umwayi-os), `queue.md` (D-97 to D-102), `docs/plans/umwayi-os-queue-2026-11-24.md` (public copy refreshed to PRs 200 to 276). The guide's draft MCP article goes in too: `site/tech/mcp-the-bridge.md` (still draft), `site/illustrations/mcp-the-bridge.svg`, and its scene in `site/tools/illustrations.py`.
- Also in this branch: the two hub updates of 2026-11-23 and 2026-11-25 (D-80 to D-95), which were committed but never merged.
- Checked: umwayi-os PR states read from GitHub on 2026-12-08 (270 merged, 276 open); the site build and the mobile check (see the PR).
- Not done: the home page still features Settlement Engine, because that choice is in miguel-site code; it needs its own miguel-site PR. Not committed: `.claude/` and `docs/plans/mcp-the-bridge-brief.pdf` (the owner decides).

## 2026-12-08 (free credits and cloud tests)

- Source: the owner's requests of 2026-12-08 (credits, AWS cases, Modal, Fireworks and Baseten decision), relayed by the guide (G-0161 to G-0174).
- Updated: `queue.md` (H-082 rewritten with the credit readings, D-103 added).
- Facts: Muse US$144.00; Modal US$100 plus US$1 a month with no card; AWS US$100 on hold (Bedrock Error 002, two support cases open); Fireworks and Baseten unused. umwayi-os PR 290 merged (CHECKED_ON_MAC True).
- Not committed yet: waits for the builder to open the hub PR. Never committed: `.claude/`, `docs/plans/mcp-the-bridge-brief.pdf`.

## 2026-12-09 (umwayi-os state and the article)

- Source: the owner's requests of 2026-12-08 and 2026-12-09, relayed by the guide (G-0187 to G-0199).
- Updated: `queue.md` (D-104 added). Notion page "umwayi-os queue and status" refreshed to 9 Dec.
- Facts: umwayi-os pull requests 299 to 303 and 307 to 310 merged on the owner word. The fix loop has its reader, cap, worktree command and records on main; the runner and same-branch publish are planned (plan 28, G-0038). Stacked tasks (G-0037) are in review as PR 311. Enforcement is still cooperative; REAL_ENFORCED_RUN_DONE is False.
- The child's will article is live on Substack (web only) and on the site with its illustration (hub PRs 68 and 69).
- Not committed yet: waits for the builder to open the hub PR (G-0200). Never committed: `.claude/`, `docs/plans/mcp-the-bridge-brief.pdf`, `site/tools/__pycache__/`.

## 2026-12-10 (Modal self-building plan, reuse map, modules)

- Source: the owner's requests of 2026-12-09 and 2026-12-10, relayed by the guide (G-0219 to G-0226).
- Updated: `queue.md` (D-105 to D-107). Notion page "umwayi-os queue and status" refreshed to 10 Dec.
- Facts: umwayi-os pull requests 322 to 331 merged on the owner word. PR 328 is the first self-repaired PR; its videos are posted. The owner set a target of the evening of 2026-12-13 for a self-building umwayi-os on Modal (one project, one user), built by two lanes (Mac builder and a Modal instance) on separate files. Plan sent to the builder as G-0226.
- Added later 2026-12-10 (G-0227 to G-0233): PRs 332 to 336 merged on the owner word (loop over all goals, CI reruns and one fix try, add-only conflicts, merge main into a conflicting PR, fast-forward main before each task). PR 337 open. Hackathon direction recorded as D-108 (Open Agentic Web Challenge, Twilio Voice AI); G-0233 asks for a multi-project design note first. AWS cases still open, Bedrock reply drafted and not sent. Notion page refreshed again.
- Added 2026-12-10 evening: PR 337 merged on the owner word (d3c5aa4). Video parameters version 2 stored (docs/plans/umwayi-video-parameters-2026-12-10.md, queue D-109), from 20 measured videos. Notion refreshed. The builder gets the new file with the hub PR; the video task itself waits for the owner yes.
- Added 2026-12-10 evening: PR 338 (G-0088 T-01, publish numbers a task in review with no worktree) merged on the owner word (037beaf).
- Added 2026-12-10 evening: PR 339 (G-0090 T-01, loop publishes a passed fix try) merged on the owner word (dbef820).
- Added 2026-12-10 evening: PR 340 (G-0091 T-01, resume after yes to a stale stop) merged on the owner word (819d30b).
- Added 2026-12-10 night: PR 341 (G-0093 T-01, publish after number-step commits) merged on the owner word (142e25b); PR 342 (G-0094 T-01, exits 0 wording) merged (23a0101).
- Added 2026-12-11: PR 343 (G-0095 T-01, plan refusal names the guide's last Ask me first) merged on the owner word (f150789).
- Added 2026-12-11: PR 344 (G-0097 T-01, GOAL_COMMANDS one name per line) merged on the owner word (2c7ac94).
- Added 2026-12-11: PR 345 (G-0096 T-01, close stale could-not-start rows) merged on the owner word (566953f). G-0241 asks the builder for a review queue design note (two tasks in review, fixed order).
- Added 2026-12-11: PR 346 (G-0099 T-01, goal report counts Files changed from the diff) merged on the owner word (ed09eea). Video parameters spec now v2.1 with VP-12 (hackathon demo cut).
- Added 2026-12-11: PR 347 (G-0241 design note, review queue of two tasks in fixed order) merged on the owner word (f09e747). The build waits for a task list the owner approves.
- Added 2026-12-11: PR 348 (G-0100 T-01, publish prints the number of a draft PR it opened) merged on the owner word (030d343).
- Added 2026-12-11: PR 349 (G-0102 T-01, repair a conflicting PR under goal.repair.lock) merged on the owner word (1a2e596).
- Added 2026-12-11 (to PR 350): PR 350 (G-0114 T-01, one repair try of at most 120 seconds) merged on the owner word (b349540). Merges today: 337 d3c5aa4, 338 037beaf, 339 dbef820, 340 819d30b, 341 142e25b, 342 23a0101, 343 f150789, 344 2c7ac94, 345 566953f, 346 ed09eea, 347 f09e747, 348 030d343, 349 1a2e596, 350 b349540. D-110 (pace rule) and D-111 (review queue note) added to queue.md. Size of umwayi-os at 566953f: 26,070 lines of product code, 65,464 of tests, 95,488 of Python in total.
- Added 2026-12-11 (after PR 350): PR 351 (outside, Q-0157, plan worktree removed at recording, outside PR does not hold the publish slot) merged on the owner word (b6c5e3f). It is the code for D-110.
- Added 2026-12-11 (after PR 351): PR 352 (G-0116 T-01, fix publish under goal.repair.lock beside a running builder) merged on the owner word (d3b07ce).
- Added 2026-12-11 (after PR 352): PR 353 (outside, Q-0140, ci_shards moves a file only when the shards are uneven) merged on the owner word (30fc7f5). It ends the shard reshuffle that appeared in 16 PRs in a row.
- PR 354 merged (c6500ef), G-0128 T-01: merge_open gives the task known-limits part the next free number. Builder test B-0450: outside PR 353 merged, PR 354 conflicted, loop fixed it in about 1 minute.
- PR 355 merged (0cbc0ca): a failed task says why (goalwhy.py, why.log mode 0600, queue row with cause, known limit 392). ci_shards.json gained one entry.
- PR 356 merged (3d2f0be), G-0129 T-01: publish pushes a branch past the reviewed tip when the extra commits are a plain main merge or regen files. Conflict test 2 (B-0451): code conflict not cleared by the add-only rule; cause Q-0197.
- PR 357 merged (42a91c9), outside: one writer for queue.md (flock on the root), one step budget reservation (budget_race exits 3), trouble.log (known limit 394).
- 2026-12-11 14:34 Owner order G-0256: one goal, one PR, the Modal run and the panel together, finish before Sunday 23:59. Plan: docs/plans/umwayi-os-modal-run-plan-2026-12-11.md.
- PR 358 merged (951a87a), G-0130 T-01: a guide start closes only queue rows of its own goal, with the run nonce and one logbook line for the reason (known limit 395).
- PR 359 merged (52f158e), G-0132 T-01: the goal loop starts the next task while at most one finished task waits to be published (MAX_WAITING 1).
- PR 360 merged (eb8a4fd), G-0133 T-01: each early return of the CI step and main merge step says its cause once per head (goalpr.merge_answer tells unreadable from mergeable).
- PR 361 merged (0ea8598), outside, concurrency step 2: each goal child has a run id, so entries and spend go to the right run (W9.R15.2 changed, known limit 397).
- 2026-12-11 23:44 Owner order G-0262: build everything left in PR 366 (L-02, L-03, T-04 code, T-06 rest, T-07, T-08 harness, T-09, the panel P-01 to P-08), then a proof phase where umwayi-os self fixes what the tests find.
- 2026-12-12 03:40 Muse free credits read on the billing page: US$143.98 (about 14,398 UU). Sent to the builder as G-0264 to refresh credits.yaml (left_uu 14398, read 2026-12-12). Reading goes stale after two days.
- 2026-12-12 Owner said review and merge 369; merged as b622263 (G-0140 T-01, driver fast forwards a clean root to main). Sent as G-0265.
- 2026-12-12 Owner said review and merge 372; merged as 02cda28 (G-0140 T-02, driver stops stale goals, at most 20 a slice). Sent as G-0266.
- 2026-12-12 Owner said review and merge 371; merged as 80c7b84 (the panel acts on the project number, judges by helper, Muse Code and OpenCode build behind the gate). Sent as G-0267. I read 200,000 of 215,000 diff characters.
- 2026-12-12 Owner said review and merge 373; merged as 14282e4 (goal next passes over a gap row that asks the owner to decide). Sent as G-0268.
- 2026-12-12 Owner said review and merge 374; merged as 8024345 (six test leftover files removed, test fixed). Sent as G-0269.
- 2026-12-12 Owner said review and merge 377; merged as 3c35147 (the panel acts during a slice, a refused merge is not asked again at the same head). Sent as G-0270.
- 2026-12-12 Owner asked to give the builder the video parameters for PR videos; spec file VIDEO-PARAMETERS-FOR-PR-VIDEOS-2026-12-12.txt in the feedback folder, sent as G-0271. Nothing starts until the owner says go.
- 2026-12-12 Owner said review and merge 378; merged as da24db2 (a passed commit status counts as green so the panel can merge). Sent as G-0272.
- 2026-12-12 Owner said review and merge 379; merged as faead5b (queue first, the builder story of a PR, optional story video). Sent as G-0273.
- 2026-12-12 Owner said review and merge 375; merged as 9faaf49 (G-0146 T-01, stale start rows of earlier goals are closed). Sent as G-0274.
- 2026-12-12 Owner said review and merge 380; merged as 773c3c4 (video switch is the video line of units.yaml; veto window does not hold the driver; keep restarts on new code). Sent as G-0275.
- 2026-12-12 Owner said review and merge 381; merged as 2498545 (G-0149 T-01, loop starts no new task while its open PR conflicts or fails CI). Sent as G-0276.
- 2026-12-12 Owner said review and merge 383; merged as ad1d032 (G-0149 T-02, one repair lane per root). Sent as G-0277.
- 2026-12-12 Owner said review and merge 382; merged as 6597f3b (every helper holds every role, OpenCode model switch with handover notes, builder story, Muse credit reading is a weekly notice, veto window 3 minutes). Sent as G-0278.
- 2026-12-13 Owner said review and merge 384; merged as 22a341a (the panel is two to six agents of two or more helpers). Sent as G-0279.
- 2026-12-13 AWS check: both support cases still open (AWS replied 11 Dec on both, no fix). Bedrock retest with Anthropic, Amazon Nova and Meta Llama models all fail with Error 002, so the block is account wide. Reply with three screenshots sent to case 179672377200445 on the owner word. Credit still US$0 used, no Bedrock path in umwayi-os.
- 2026-12-13 Follow up sent to AWS on the Kiro case 179486219700965 on the owner word (charge, credit, seat, link to the Bedrock block, asks for a date).
- 2026-12-13: guide merged PR 385 (11cdaff), channel G-0280.
- 2026-12-13: guide merged PR 387 (f0a7f15), channel G-0281.
- 2026-12-13: guide merged PR 386 (66f28df), channel G-0282.
- 2026-12-13: guide merged PR 388 (d99fbb6), channel G-0283.
- 2026-12-13: guide merged PR 389 (597107c), channel G-0284.
- 2026-12-13: guide merged PR 390 (ad79ffa), channel G-0285.
- 2026-12-13: guide merged PR 391 (f6d99bd), channel G-0286.
- 2026-12-13: guide merged PR 392 (a6188df), channel G-0287.
- 2026-12-13: guide merged PR 393 (54dd36b), channel G-0288.
- 2026-12-13: guide merged PR 395 (f470cc4), channel G-0289.
- 2026-12-13: guide merged PR 396 (323339e), channel G-0290.
- 2026-12-13: guide merged PR 394 (8011b85), channel G-0291.
- 2026-12-13: guide merged PR 398 (990562a), channel G-0292.
- Not done: nothing on Modal has run yet. The owner has not yet answered the per-lane PR rule, the Modal Secrets or the go words.
