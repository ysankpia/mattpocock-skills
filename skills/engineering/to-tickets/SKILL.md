---
name: to-tickets
description: "Break a plan, spec, or the current conversation into tracer-bullet tickets with blocking edges, published as GitHub issues or local files."
disable-model-invocation: true
---

# To Tickets

Break a plan, spec, or conversation into a set of **tickets**: tracer-bullet vertical slices, each declaring the tickets that **block** it.

## Process

### 1. Gather context

Work from whatever is already in the conversation context. If the user passes a reference (a spec path, an issue number, or a URL) as an argument, fetch it and read its full body and comments.

### 2. Explore the codebase (optional)

If you have not already explored the codebase, do so to understand the current state of the code. Ticket titles and descriptions should use the project's domain glossary vocabulary.

Look for opportunities to prefactor the code to make the implementation easier. Make the change easy, then make the easy change.

### 3. Draft vertical slices

Break the work into **tracer bullet** tickets.

<vertical-slice-rules>

- Each slice cuts a narrow but COMPLETE path through every layer (schema, API, UI, tests): vertical, NOT a horizontal slice of one layer
- A completed slice is demoable or verifiable on its own
- Each slice is sized to fit in a single fresh context window
- Any prefactoring should be done first

</vertical-slice-rules>

Give each ticket its **blocking edges**: the other tickets that must complete before it can start. A ticket with no blockers can start immediately.

**Wide refactors are the exception to vertical slicing.** A **wide refactor** is one mechanical change (rename a column, retype a shared symbol) whose **blast radius** fans across the whole codebase, so a single edit breaks thousands of call sites at once and no vertical slice can land green. Do not force it into a tracer bullet. Sequence it as **expand and contract**. First expand: add the new form beside the old so nothing breaks. Then migrate the call sites over in batches sized by blast radius (per package, per directory), each batch its own ticket blocked by the expand, keeping CI green batch to batch because the old form still exists. Finally contract: delete the old form once no caller remains, in a ticket blocked by every migrate batch. When even the batches cannot stay green alone, keep the sequence but let them share an integration branch that all block a final integrate-and-verify ticket. Green is promised only there.

### 4. Confirm the breakdown

Present the proposed breakdown as a numbered list. For each ticket, show:

- **Title**: short descriptive name
- **Blocked by**: which other tickets (if any) must complete first
- **What it delivers**: the end-to-end behavior this ticket makes work

Ask the user:

- Does the granularity feel right? Too coarse or too fine?
- Are the blocking edges correct? Does each ticket only depend on tickets that genuinely gate it?
- Should any tickets be merged or split further?

Iterate until the user approves the breakdown.

### 5. Publish the tickets

Default: publish one GitHub issue per ticket in dependency order (blockers first) with `gh issue create --title "<ticket title>" --body-file <path>`. Check that `gh` is authenticated and the repository has a GitHub remote first. Set each ticket's `Blocking edges` to the blocking issue numbers, or `None`.

If the repository has no GitHub remote, or the user asks for local output: print the tickets in the conversation or write one file per ticket under `.tmp/tickets/<NN>-<slug>.md`, numbered from `01` in dependency order. `.tmp/` is git-ignored. Never commit tickets to the repository.

Work the **frontier**: any ticket whose blockers are all done. For a purely linear chain that means top to bottom.

Do NOT close or modify any parent issue.

## Ticket template

Use this body for every ticket:

<ticket-template>

## Goal & Non-goals

State the end-to-end behavior this ticket makes work, from the user's perspective. List the boundaries this ticket does not cross.

## Done means

Write falsifiable pass or fail criteria. Include the exact command, assertion, expected output, or number. Do not use vague adjectives.

## Required evidence

List the real artifacts the implementation must return: command output, a diff, test results, or screenshots. A green build alone does not count.

## Blocking edges

List the blocking ticket numbers, or write `None`.

## Handoff

Execute each ticket in a fresh session and isolated git worktree via /poteto-mode.

</ticket-template>

Avoid specific file paths or code snippets in tickets: they go stale fast. Exception: if a prototype produced a snippet that encodes a decision more precisely than prose can (state machine, reducer, schema, type shape), inline it and note briefly that it came from a prototype. Trim to the decision-rich parts, not a working demo, just the important bits.
