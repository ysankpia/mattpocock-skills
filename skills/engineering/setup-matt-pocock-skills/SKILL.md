---
name: setup-matt-pocock-skills
description: "Prepare a repository for the planning skills: check GitHub CLI auth and origin, ignore .tmp/, and confirm the existing references planning should use."
disable-model-invocation: true
---

# Setup Matt Pocock's Skills

Run this once per repository before the first planning flow. It checks the repository setup and stops. It never creates planning documents.

## 1. Check GitHub output

Run `gh auth status` and `git remote get-url origin`. If `gh` is missing, unauthenticated, or `origin` is missing or not a GitHub URL, tell the user that local output will fall back to the conversation. Do not change authentication or add a remote.

## 2. Ignore `.tmp/`

Check whether `.gitignore` already ignores `.tmp/`:

```bash
git check-ignore -q .tmp/
```

If the command exits non-zero, append `.tmp/` to `.gitignore`.

## 3. Confirm existing references

Ask whether the repository already has an `ARCHITECTURE.md` at the root or another authoritative document the planning skills should reference for architecture and terminology. Use what the user names. Do not create these files.

## Never do

Do not create `GLOSSARY.md`, ADRs or `docs/adr/`, `docs/agents/`, `triage-labels.md`, other long-term planning documents, GitLab or local issue-tracker config, or symlinks. Do not overwrite existing user configuration. Do not reference deleted skills.

MATT uses GitHub Issues as the default handoff surface for specs and tickets.
