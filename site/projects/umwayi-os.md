---
title: "umwayi-os"
date: 2026-11-10
updated: 2026-12-08
summary: "A rules layer for AI coding agents. It checks every action, keeps a tamper-evident log, limits spend, and builds software through goals, one task per branch."
draft: false
status: "In build"
statusVariant: primary
category: "AI engineering"
stack: ["Python", "Git", "Claude Code", "OpenCode", "Muse"]
link: "/projects/umwayi-os"
linkLabel: "Read about umwayi-os"
links:
  - label: "View on GitHub"
    url: "https://github.com/Miguel-Shinyenyi/umwayi-os"
illustration: yes-no-or-ask-me-first.svg
illustrationAlt: "Three doors in a row, marked yes, no and ask me first. A sheep stands at the ask me first door while the shepherd looks on."
---

## What it is

umwayi-os sits between you and the AI coding agents you use: Claude Code, OpenCode and Muse.
A rules file decides each action. The answer is Yes, No or Ask me first. A hash-chained log
records what happened, so an edit to the past shows. A budget limits spend. A kill switch
stops it.

## How it builds

You give it a goal. It plans the tasks, runs each one in its own git worktree, tests the
result, and prepares one pull request per task. It has built two of its own modules this way:
`goalpush.py` and the `goal publish` command. A person still generated the derived files,
pushed the branch and merged it.

## What is proven and what is not

270 pull requests have merged. Agents run under the rules today in cooperative mode: the
agent is asked to follow them, and the log shows what it did. The next step is a real run
where the rules hold even when the agent does not cooperate. It happens on Claude Code first,
then OpenCode, then Muse, each on video. Nothing is claimed for it until that run is recorded
and I sign it off.

## Where it goes next

A fix loop that reads failed checks and tries again. An auto mode that starts with a short
grill of questions. Many projects and sessions side by side. An application on top of the
terminal.

## What I took from it

1. A claim is only as good as the run that shows it. If it is not on video and in the log, I
   do not say it.
2. One pull request at a time is slower on paper and faster in practice. Nothing collides,
   and every failure has one cause.
3. A tool that builds itself still needs a person at the merge. The goal can plan, build and
   test; the yes stays with me.
