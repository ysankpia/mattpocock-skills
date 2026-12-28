---
name: domain-modeling
description: "Sharpen a project's domain language during planning: challenge terms, probe edge cases, and carry resolved terms into the current spec. Never creates GLOSSARY.md or ADRs."
---

# Domain Modeling

Actively sharpen the project's domain model as you plan. Challenge terms, invent edge-case scenarios, and settle the concepts the spec and tickets depend on. This skill is optional; skip it when the requirement is simple or the terms are already clear.

## What to explore

- Entities, relationships, rules, and boundaries that the requirement depends on.
- Terms that are vague, overloaded, or in conflict with how the project already uses them.
- Concrete scenarios that probe edge cases and force the user to be precise about boundaries between concepts.

## Where the results go

- Put resolved terms and rules into the current spec issue through `/to-spec`, or keep them in the conversation when no spec issue exists.
- Reference the project's existing main document, `ARCHITECTURE.md` at the repository root, or another authoritative source the user names for existing terminology and architecture constraints.
- Do not create `GLOSSARY.md`, ADRs or `docs/adr/`, `docs/agents/`, or any other long-term domain document.
- If no authoritative source exists, do not invent one. Record only what the user confirms for the current spec.

## During the session

### Challenge existing language

When the user uses a term that conflicts with an existing authoritative source, call it out immediately. "The project defines 'cancellation' as X, but you seem to mean Y. Which is it?"

### Sharpen fuzzy language

When the user uses vague or overloaded terms, propose a precise canonical term. "You're saying 'account': do you mean the Customer or the User? Those are different things."

### Qualify generic nouns

When a generic noun (action, event, status, type) would mean two things in one context, qualify it with the concept that owns it: **Message Action**, not **Action**.

### Discuss concrete scenarios

When domain relationships are being discussed, stress-test them with specific scenarios. Invent scenarios that probe edge cases and force the user to be precise about the boundaries between concepts.

### Cross-reference with code

When the user states how something works, check whether the code agrees. If you find a contradiction, surface it: "Your code cancels entire Orders, but you just said partial cancellation is possible. Which is right?"

### Hand the result to planning

When the analysis settles, carry the resolved terms, rules, and boundaries into `/to-spec` and `/to-tickets`. Do not turn the analysis into a separate document.
