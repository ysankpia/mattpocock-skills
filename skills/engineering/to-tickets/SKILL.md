---
name: to-tickets
description: "Break a plan, spec, or the current conversation into tracer-bullet tickets with blocking edges, published as GitHub issues or local files."
disable-model-invocation: true
---

# To Tickets

Break a plan, spec, or conversation into a set of **tickets**: tracer-bullet vertical slices, each declaring the tickets that **block** it.

Tickets are the handoff from planning to pstack. They describe business goals, scope, and acceptance outcomes. They do not prescribe pstack skills, implementation steps, or a new session or git worktree.

## Process

### 1. Gather context

Work from whatever is already in the conversation context. If the user passes a reference (a spec path, an issue number, or a URL) as an argument, fetch it and read its full body and comments.

### 2. Explore the codebase (optional)

If you have not already explored the codebase, do so to understand the current state of the code. Use the project's existing terminology from its main document, `ARCHITECTURE.md` at the repository root, or another authoritative source the user names. Do not create `GLOSSARY.md` or ADRs, and do not invent project constraints.

Look for opportunities to prefactor the code to make the implementation easier. "Make the change easy, then make the easy change."

### 3. Draft vertical slices

Break the work into **tracer bullet** tickets.

<vertical-slice-rules>

- Each slice cuts a narrow but COMPLETE path through every layer (schema, API, UI, tests): vertical, NOT a horizontal slice of one layer
- Each slice delivers a business capability or user-visible behaviour
- A completed slice is demoable or verifiable on its own
- Each slice is sized to fit in a single fresh context window
- Any prefactoring should be done first

</vertical-slice-rules>

Give each ticket its **blocking edges**: the other tickets that must complete before it can start. A ticket with no blockers can start immediately. Add an edge only when the dependency genuinely gates the ticket, so unblocked tickets can proceed independently.

**Wide refactors are the exception to vertical slicing.** A **wide refactor** is one mechanical change (rename a column, retype a shared symbol) whose **blast radius** fans across the whole codebase, so a single edit breaks thousands of call sites at once and no vertical slice can land green. Do not force it into a tracer bullet. Sequence it as **expand and contract**. First expand: add the new form beside the old so nothing breaks. Then migrate the call sites over in batches sized by blast radius (per package, per directory), each batch its own ticket blocked by the expand, keeping CI green batch to batch because the old form still exists. Finally contract: delete the old form once no caller remains, in a ticket blocked by every migrate batch. When even the batches cannot stay green alone, keep the sequence but let them share an integration branch that all block a final integrate-and-verify ticket. Green is promised only there.

### 4. Quiz the user

Present the proposed breakdown as a numbered list. For each ticket, show:

- **Title**: short descriptive name
- **Blocked by**: which other tickets (if any) must complete first
- **What it delivers**: the end-to-end behaviour this ticket makes work

Ask the user:

- Does the granularity feel right? (too coarse / too fine)
- Are the blocking edges correct: does each ticket only depend on tickets that genuinely gate it?
- Should any tickets be merged or split further?

Iterate until the user approves the breakdown.

### 5. Publish the tickets

Default: publish one GitHub issue per ticket in dependency order (blockers first) with `gh issue create --title "<ticket title>" --body-file -` (pipe the body through stdin). Check that `gh` is authenticated and the repository has a GitHub remote first. Prefer GitHub's native links: when the source is a spec issue, pass `--parent <spec issue>` so each ticket is a sub-issue; pass `--blocked-by <issue numbers>` for blocking edges. Otherwise set each ticket's `Blocked by` to the blocking issue numbers, or `None`. Add a reference to the parent spec issue in `Context` when it is not already linked.

If the repository has no GitHub remote, or the user asks for local output: print the tickets in the conversation. Write one file per ticket under `.tmp/tickets/<NN>-<slug>.md` only when the user explicitly asks for files, numbered from `01` in dependency order. `.tmp/` is git-ignored. Never commit tickets to the repository or write them into `docs/`.

Work the **frontier**: any ticket whose blockers are all done. For a purely linear chain that means top to bottom.

Do NOT close or modify any parent issue.

## Ticket template

Use this body for every ticket. Include only the sections the ticket needs; omit a section rather than leaving it empty.

<ticket-template>

## What to build

The end-to-end behaviour this ticket makes work, from the user's perspective, not a layer-by-layer implementation list.

## Context

Why this ticket exists, how it relates to the parent spec, and the existing project references a reader needs. Link the parent spec issue when there is one.

## Scope

What this ticket covers and what it leaves to other tickets.

## Non-goals

Optional. Omit this section when Scope already makes the boundary clear. List tempting work or adjacent concerns this ticket does not do.

## Constraints

Project constraints the work must respect, taken from existing sources such as `ARCHITECTURE.md` at the repository root, the spec, or the user. Do not invent constraints.

## Acceptance criteria

- [ ] Criterion 1
- [ ] Criterion 2

## Verification

How the result can be verified: the command, assertion, expected output, or behaviour to observe.

## Blocked by

A reference to each blocking ticket, or "None (can start immediately)". Omit this section when blockers are set as native GitHub blocking links.

</ticket-template>

Avoid specific file paths, function names, or code snippets in tickets: they go stale fast and pre-empt implementation decisions that belong to pstack. Exception: if a prototype produced a snippet that encodes a decision more precisely than prose can (state machine, reducer, schema, type shape), inline it and note briefly that it came from a prototype. Trim to the decision-rich parts, not a working demo, just the important bits.

Tickets describe business goals, scope, and acceptance outcomes. Do not turn a ticket into a pstack script: do not prescribe pstack skills or implementation steps, and do not require a new session or git worktree. Whether to use an isolated worktree or fresh session is pstack's decision based on parallelism and risk.
