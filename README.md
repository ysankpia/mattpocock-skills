# Droid Planning Skills

A trimmed fork of Matt Pocock's skills, packaged for Factory Droid. It covers the 0 to 1 planning loop: sharpen the problem, settle domain terms, write a spec, and split it into executable tickets. Execution belongs to pstack.

## Skills

- [setup-matt-pocock-skills](./skills/engineering/setup-matt-pocock-skills/SKILL.md): check GitHub auth and origin, ignore `.tmp/`, and offer a root `GLOSSARY.md` skeleton.
- [grilling](./skills/productivity/grilling/SKILL.md): the interview primitive. Rounds, frontier, facts found by the agent, decisions made by the user.
- [grill-me](./skills/productivity/grill-me/SKILL.md): a stateless requirement interview that leads into the planning chain.
- [domain-modeling](./skills/engineering/domain-modeling/SKILL.md): sharpen domain terms and maintain a root `GLOSSARY.md`.
- [to-spec](./skills/engineering/to-spec/SKILL.md): synthesize settled decisions into a spec and publish it as a GitHub issue.
- [to-tickets](./skills/engineering/to-tickets/SKILL.md): split a spec into tracer-bullet tickets with blocking edges.
- [handoff](./skills/productivity/handoff/SKILL.md): compress context for another session, tool, or repository.
- [ask-matt](./skills/engineering/ask-matt/SKILL.md): route to the right skill and phase boundary.

## Main flow

Run `/setup-matt-pocock-skills` once per repository. Then:

`/grill-me` -> `/domain-modeling` (optional) -> `/to-spec` -> `/to-tickets` -> hand off to `pstack`.

## Boundary with pstack

This plugin stops at tickets. Codebase research, architecture, prototypes, implementation, TDD, code review, PRs, and retrospectives belong to pstack: `/how`, `/why`, `/architect`, `/poteto-mode`, `/tdd`, `/reflect`, `/correct`. Install pstack separately and use it for execution.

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
