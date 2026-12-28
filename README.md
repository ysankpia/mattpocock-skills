# Droid Planning Skills

A trimmed fork of Matt Pocock's skills, packaged for Factory Droid. It covers the 0 to 1 planning loop: sharpen the problem, settle domain terms, write a spec, and split it into executable tickets. Execution belongs to pstack.

## Skills

- [setup-matt-pocock-skills](./skills/engineering/setup-matt-pocock-skills/SKILL.md): check GitHub auth and origin, ignore `.tmp/`, and confirm the existing references planning should use.
- [grilling](./skills/productivity/grilling/SKILL.md): the interview primitive. Rounds, frontier, facts found by the agent, decisions made by the user.
- [grill-me](./skills/productivity/grill-me/SKILL.md): a stateless requirement interview that leads into the planning chain.
- [domain-modeling](./skills/engineering/domain-modeling/SKILL.md): sharpen domain terms and carry the results into the spec, without creating a glossary file.
- [to-spec](./skills/engineering/to-spec/SKILL.md): synthesize settled decisions into a spec and publish it as a GitHub issue.
- [to-tickets](./skills/engineering/to-tickets/SKILL.md): split a spec into tracer-bullet GitHub tickets with blocking edges.
- [handoff](./skills/productivity/handoff/SKILL.md): compress context for another session, tool, or repository.
- [ask-matt](./skills/engineering/ask-matt/SKILL.md): route to the right skill and phase boundary.

## Main flow

Run `/setup-matt-pocock-skills` once per repository. Then:

`/grill-me` -> `/domain-modeling` (optional) -> `/to-spec` -> `/to-tickets` -> hand off to `pstack`.

Planning output lives in GitHub issues. Temporary files go under `.tmp/` only when you ask for a file.

## Boundary with pstack

This plugin stops at tickets. Codebase understanding, architecture, technical design, implementation, TDD, debugging, refactoring, code review, verification, and delivery belong to pstack. Install pstack separately and use it for execution; pstack reads each ticket, the project README, and `ARCHITECTURE.md` at the repository root, then chooses its own playbooks.

## Install for Factory Droid

From GitHub:

```bash
droid plugin marketplace add <owner>/mattpocock-skills
droid plugin install mattpocock-skills@mattpocock-skills --scope user
```

From a local checkout:

```bash
droid plugin marketplace add ./mattpocock-skills
droid plugin install mattpocock-skills@mattpocock-skills --scope user
```

## Verify

```bash
bash scripts/verify-fork.sh
```

## License

MIT. Based on Matt Pocock's skills.
