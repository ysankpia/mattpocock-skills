---
name: setup-matt-pocock-skills
description: "Prepare a repository for the planning skills: check GitHub CLI auth and origin, ignore .tmp/, and offer a root GLOSSARY.md skeleton."
disable-model-invocation: true
---

# Setup Matt Pocock's Skills

Run this once per repository before the first planning flow. It does three things and stops.

## 1. Check GitHub output

Run `gh auth status` and `git remote get-url origin`. If `gh` is missing, unauthenticated, or `origin` is missing or not a GitHub URL, tell the user that local output will fall back to `.tmp/`. Do not change authentication or add a remote.

## 2. Ignore `.tmp/`

Check whether `.gitignore` already ignores `.tmp/`:

```bash
git check-ignore -q .tmp/
```

If the command exits non-zero, append `.tmp/` to `.gitignore`.

## 3. Offer a glossary skeleton

Ask the user whether to create a minimal `GLOSSARY.md` at the repository root. If yes, write only the title and this two-line format example:

```markdown
# Glossary

**Term**: One or two sentence definition.
_Avoid_: near-miss, synonym
```

If the user says no, leave the repository without a glossary. Do not create any other glossary file.

## Never do

Do not create `docs/adr/`, `docs/agents/`, `triage-labels.md`, GitLab or local issue-tracker config, or symlinks. Do not reference deleted skills.
