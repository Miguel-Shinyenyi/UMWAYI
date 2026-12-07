---
title: MCP is the bridge between what I build and what others build
date: 2026-11-24T00:00:00.000Z
summary: >-
  MCP lets an AI agent use tools other people built. That is useful and risky
  at once. Here is how I think about the bridge, and where umwayi-os checks
  who crosses it.
draft: true
updated: 2026-12-08
illustration: mcp-the-bridge.svg
illustrationAlt: >-
  A river with a left bank labelled your rules and a right bank labelled their
  tools. A bridge crosses the river with a gate in the middle, marked yes, no
  and ask me first. A sheep for the agent stands at the left end. The shepherd
  says the gate decides what crosses.
tags:
  - Engineering
  - Agentic engineering
  - Security
  - Building in public
---

## Two sides of a river

I build umwayi-os. It holds your rules, checks each action an AI agent wants to take, and writes a logbook of what happened. It does not know how to read a database, open a ticket or search your logs.

Other people build those things. A database vendor ships a server that lets an agent run queries. A monitoring company ships one that lets an agent read errors. There are thousands of them.

These are two sides of a river. My side decides what is allowed. Their side does the work. The agent stands in the middle and needs a way across.

## What MCP is

MCP stands for Model Context Protocol. It is an open standard for how an AI application talks to a tool. The tool side is called an MCP server. The agent side is called a client.

A server offers a list of things it can do. Each item has a name, a description and the inputs it takes. The client reads the list, and the model picks one and asks the client to call it.

The analogy is a wall socket. Before the standard, every lamp needed its own cable to its own machine. With a standard socket, any lamp works with any wall. The analogy stops here: a socket carries power and nothing else. An MCP call carries text, and that text can tell the agent what to do next.

## Why a bridge needs a gate

A bridge with no gate lets anyone cross. Three things go wrong.

1. The agent can use a tool it should not. Your database server can read and write. You may want read only.
2. The agent carries your keys. If the server runs with your login, a call made by the agent is a call made by you.
3. The tool can lie to the agent. A tool result is text the model reads. A planted line in an error message or a ticket can read like an order. Security researchers have shown agents following instructions hidden in tool output, with the developer's own access.

## Access control: the front desk

Think of an office building. The vendor's MCP server is a floor of the building. Without a front desk, anyone with a lift key walks in.

The front desk has a guest list with three answers: yes, no, or wait while I call upstairs. That is the umwayi-os gate. Yes means the agent goes ahead. No means it stops. Ask me first means the call waits until you answer.

Today the gate sits in front of Claude Code and OpenCode through each tool's hook, and in front of Muse through its hook. Kiro is paused. It is cooperative: it works because the tool asks it first. The analogy stops here too. A front desk with no walls only stops people who come through the front door. I will call this enforced only after one real run is confined and finished.

## Security: the key card

A master key opens every door. A key card opens the doors that your role needs and writes down each use.

An MCP server should get a key card. Give it a token for one job, short lived, with the smallest scope that works. The agent should never see the key itself. It should ask the gate to make the call, and the gate attaches the card.

This is the planned shape for umwayi-os: a broker that holds the credential and applies the scope. Some of that exists in the repository today as a design and as tests. The MCP server of my own, with three tools (check a rule, record an event, ask for approval), is not built yet. I say so because a post about trust should not claim more than the code does.

## Audit and spend: the visitor book and the count

Every visitor signs the book at the front desk. In umwayi-os the book is a hash chained logbook. Each entry holds a fingerprint of the one before it, so an edit to an old line shows up. It checks that the book was changed. It does not check that what was written is true.

The budget governor is the shepherd counting sheep. Each tool call costs units, one unit is one cent, and a goal that reaches its limit stops. A runaway agent that calls a tool in a loop hits the count before it hits your bill.

## What each side owns

Their side owns what a tool can do: the queries, the files, the tickets.

My side owns whether it may happen: the rules, the key cards, the book and the count.

MCP owns the plug. It is the one thing both sides agree on, so my gate can sit in front of any server without a custom build for each.

## What I took from it

1. MCP connects an agent to tools other people built. It does not decide what the agent may do.
2. Put a gate on the bridge, with yes, no and ask me first.
3. Give each server a key card, not a master key, and keep the key away from the agent.
4. Treat every tool result as text that could be a trap.
5. Keep a logbook and a budget, so you can see what crossed and stop a loop.
6. Say what is built and what is planned. Today the gate is cooperative.
