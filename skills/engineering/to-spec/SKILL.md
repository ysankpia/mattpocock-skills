---
name: to-spec
description: "Turn the current conversation into a spec and publish it as a GitHub issue: no interview, just synthesis of what you have already discussed."
disable-model-invocation: true
---

This skill turns the current conversation and codebase understanding into a spec. Do not interview the user and do not reopen decisions already settled. Synthesize only what the conversation has established. If a decision is still open, record it under Further Notes instead of interviewing the user.

Skip this skill when the requirement is simple enough to plan without a full spec. A spec issue is a planning artifact, not a long-term architecture document.

## Process

1. Explore the repository if you have not already. Use the project's existing terminology from its main document, `ARCHITECTURE.md` at the repository root, or another authoritative source the user names. Do not create `GLOSSARY.md` or ADRs.

2. Define the seams at which you will test the feature before writing prose. Prefer existing seams, and use the highest seam available. If a new seam is needed, propose it at the highest point you can. Fewer seams are better, and one seam is ideal. Confirm the seams with the user only when the seam choice is genuinely uncertain or a new seam is proposed; do not add a confirmation gate when the seam is obvious.

3. Write the spec with the template below.

4. Publish the spec:
   - Default: create a GitHub issue with `gh issue create --title "<spec title>" --body-file -` (pipe the body through stdin). Check that `gh` is authenticated and the repository has a GitHub remote first.
   - If the repository has no GitHub remote, or the user asks for local output: print the spec in the conversation. Write it to `.tmp/specs/<slug>.md` only when the user explicitly asks for a file. `.tmp/` is git-ignored. Never write the spec into `docs/` or commit it to the repository.

## Spec template

<spec-template>

## Problem Statement

The problem that the user is facing, from the user's perspective.

## Solution

The solution to the problem, from the user's perspective.

## User Stories

A LONG, numbered list of user stories. Each user story should be in the format of:

1. As an <actor>, I want a <feature>, so that <benefit>

<user-story-example>
1. As a mobile bank customer, I want to see balance on my accounts, so that I can make better informed decisions about my spending
</user-story-example>

This list of user stories should be extremely extensive and cover all aspects of the feature.

## Test Seams

Include this section only when the seam choice is non-obvious or a new seam is proposed. Name the existing seam to use, or the highest new seam to add. State why fewer seams are better here.

## Implementation Decisions

A list of implementation decisions that were made. This can include:

- The modules that will be built or modified
- The interfaces of those modules that will be modified
- Technical clarifications from the developer
- Architectural decisions
- Schema changes
- API contracts
- Specific interactions

Do NOT include specific file paths or code snippets. They may end up being outdated very quickly.

Exception: if a prototype produced a snippet that encodes a decision more precisely than prose can (state machine, reducer, schema, type shape), inline it within the relevant decision and note briefly that it came from a prototype. Trim to the decision-rich parts, not a working demo, just the important bits.

## Testing Decisions

A list of testing decisions that were made. Include:

- A description of what makes a good test (only test external behavior, not implementation details)
- Which modules will be tested
- Prior art for the tests (that is, similar types of tests in the codebase)

## Non-goals

An explicit list of what this spec does not do. Name the boundaries and the tempting work that is out of scope.

## Further Notes

Any further notes about the feature, including open decisions that were not settled.

</spec-template>
