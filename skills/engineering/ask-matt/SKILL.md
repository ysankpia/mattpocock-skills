---
name: ask-matt
description: "Ask which skill or flow fits your situation. A router over the planning skills in this plugin."
disable-model-invocation: true
---

# Ask Matt

<!-- verify-fork:boundary:start -->
Use this plugin for 0 to 1 planning only: requirement grilling, domain terms, spec convergence, and ticket splitting.

For codebase understanding, architecture, technical design, implementation, TDD, debugging, refactoring, code review, or delivery, hand the tickets to pstack. pstack owns execution and chooses its own playbooks.
<!-- verify-fork:boundary:end -->

Before describing a skill or skipping it, read its `SKILL.md`. The summaries here are for orientation only.

## Precondition

Run `/setup-matt-pocock-skills` once per repository before the first planning flow.

## Main flow

`/grill-me` -> `/domain-modeling` (optional) -> `/to-spec` -> `/to-tickets` -> hand off to `pstack`.

Keep the planning chain in one context window. Hand off to pstack when the tickets are ready.

- If the user already supplied complete requirements, skip `/grill-me` and continue from the next needed step.
- Skip any step a simple requirement does not need.
- This plugin stops at tickets. Do not implement code, design architecture, or run TDD here.

## Skill routing

| Skill | Use it when |
| --- | --- |
| `/setup-matt-pocock-skills` | You are preparing a repository before the first planning flow. |
| `/grilling` | You want the raw interview primitive: rounds, frontier, facts found by the agent, decisions made by you. |
| `/grill-me` | You are starting a 0 to 1 plan and want a stateless interview that sharpens it. |
| `/domain-modeling` | You need to sharpen domain terms or boundaries before the spec. Optional; skip for simple work. |
| `/to-spec` | The conversation has settled enough decisions to synthesize a spec. |
| `/to-tickets` | A spec or plan is ready to split into tracer-bullet tickets with blocking edges. |
| `/handoff` | Work is moving to another session, tool, repository, or person. |

## Phase boundaries

Pick one option at the boundary between phases, not in the middle of one.

| Option | Use it when |
| --- | --- |
| Continue | The next phase needs this context, or enough context remains to finish it. |
| `/clear` | Everything in this session is irrelevant to what comes next. |
| `/handoff` | Work is moving to a new session, tool, repository, or person. |
| Subagent | The task is tightly scoped and can run without you. |
| `/compact` | Relevant context must stay, but the window needs room and you stay in the loop. |
