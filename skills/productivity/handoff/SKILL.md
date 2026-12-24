---
name: handoff
description: "Compact the current conversation into a handoff document for another agent to pick up."
argument-hint: "What will the next session be used for?"
disable-model-invocation: true
---

Write a handoff document that summarizes the current conversation so a fresh agent can continue the work. Use this for cross-session, cross-tool, or repository-switch handoff. Do not use it when the next step stays in the same session and repository.

By default, output the handoff document in the conversation. If the user asks for a file, write it to `.tmp/handoff/<slug>.md` in the current repository. Ensure `.tmp/` is git-ignored, and never commit the handoff document.

Start the document with the date and time you wrote it. Tell the next agent that every claim was true then but may have moved on: check branches, issues, and other state before acting on it.

Include a "Suggested skills" section naming the skills the next agent should call. Use this plugin's skills or pstack skills as appropriate.

Do not duplicate content already captured in other artifacts (specs, plans, issues, commits, diffs). Reference them by path or URL instead.

Redact any sensitive information, such as API keys, passwords, or personally identifiable information.

If the user passed arguments, treat them as a description of what the next session will focus on and tailor the document accordingly.
