---
name: domain-modeling
description: "Build and sharpen a project's domain model. Use when discussing codebase terminology or writing or editing GLOSSARY.md."
---

# Domain Modeling

Actively build and sharpen the project's domain model as you design. Challenge terms, invent edge-case scenarios, and write resolved terms to the glossary as they crystallise. Reading `GLOSSARY.md` for vocabulary is not this skill. This skill is for changing the model, not just consuming it.

## One glossary at the repository root

Maintain one `GLOSSARY.md` at the repository root. Do not create any other glossary or decision files.

Create `GLOSSARY.md` lazily when the first term is resolved. Use the format in [GLOSSARY-FORMAT.md](./GLOSSARY-FORMAT.md).

Each entry is limited to a one or two sentence definition plus an `_Avoid_` list:

- A one or two sentence definition of what the term is.
- An `_Avoid_` line listing the synonyms and near-misses the project must not use.

The glossary is a lint target. Keep each entry short, canonical, and stable enough for a term check to enforce. Never write specs, implementation details, or meeting notes into `GLOSSARY.md`. It is a glossary and nothing else.

## During the session

### Challenge against the glossary

When the user uses a term that conflicts with the existing language in `GLOSSARY.md`, call it out immediately. "Your glossary defines 'cancellation' as X, but you seem to mean Y. Which is it?"

### Sharpen fuzzy language

When the user uses vague or overloaded terms, propose a precise canonical term. "You're saying 'account': do you mean the Customer or the User? Those are different things."

### Qualify generic nouns

When a generic noun (action, event, status, type) would mean two things in one context, qualify it with the concept that owns it: **Message Action**, not **Action**.

### Discuss concrete scenarios

When domain relationships are being discussed, stress-test them with specific scenarios. Invent scenarios that probe edge cases and force the user to be precise about the boundaries between concepts.

### Cross-reference with code

When the user states how something works, check whether the code agrees. If you find a contradiction, surface it: "Your code cancels entire Orders, but you just said partial cancellation is possible. Which is right?"

### Update GLOSSARY.md inline

When a term is resolved, update `GLOSSARY.md` right there. Do not batch these up. Capture terms as they happen.
