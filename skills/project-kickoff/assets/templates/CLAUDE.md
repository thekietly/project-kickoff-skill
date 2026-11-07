# {{Project name}}

{{One paragraph: what it does, for whom, and whether real users may come (if so: security, privacy and law apply in full).}}

**Before starting any work, read [`docs/STATUS.md`](docs/STATUS.md)**, then [`docs/SETUP.md`](docs/SETUP.md) for anything not done yet.

## Where things are

| Path | What |
| --- | --- |
| `docs/STATUS.md` | Current stage, next slice, environment facts, gotchas. Read first; update in every slice PR |
| `docs/SETUP.md` | Everything not done: settings and secrets (where and how), security fixes, gaps, backlog, open questions, future ideas. Add a row whenever you leave something unfinished |
| `docs/compliance/` | Personal-data inventory and other compliance drafts. Update when a personal-data field is added, moved or dropped |
| `docs/runbooks/operations.md` | Backups, rollback, alerts, incident and breach response |
| `README.md` | Folder map and page list. Update it when you add a top-level folder, package or page |
| `docs/discovery/discovery-summary.md` | Requirement, story, risk and question IDs. Cite these IDs |
| `docs/design/` | Design pack |
| `docs/adr/` | Decision records |
| `.claude/agents/`, `.claude/skills/` | Project reviewers and workflows |

## Commands

| Command | Does |
| --- | --- |
| {{install}} | Install |
| {{dev}} | Run locally |
| {{check}} | Lint + typecheck + tests; run before every push |
| {{build}} | Production build |

## Non-negotiables

Do not trade these away for convenience; raise an ADR instead.

{{1. Rule. (Source: law / FR / R)}}

## Package / module rules

{{Per area: what may depend on what, where data access lives, where secrets may be read, testing rules (real database, synthetic data only, injected clock).}}

## Conventions

- {{Language and strictness}}. {{Money, time zone and date rules.}}
- UI copy is {{UI language}}. Docs and code are {{docs language}} only; never translate a document.
- Commit subjects, PR titles and branch names: `{{ID-123}} short imperative description`; branch ≤ 60 chars, no brackets or colons.
- PR descriptions follow `.github/pull_request_template.md`; "What changed" is required (CI checks it).
- Code comments: default none; only a non-obvious why, a gotcha or an external constraint.

## How we work ({{lean|thorough}} mode)

1. **Ship slices, not items.** One branch and PR per slice; list every backlog ID in the PR.
2. **CI is the gate.** Run the checks before pushing; merge when CI and the preview are green.
3. **Review what's risky.** Run `security-compliance-reviewer` on slices that change migrations or access control, auth, data import, AI payloads or prompts, or add an external service.
4. **Docs follow contracts.** Edit a design doc when a contract changes; decisions get ADRs; scope changes update the discovery IDs; implementation notes go in the PR.
5. **Flag unfinished work in `docs/SETUP.md`** in the same PR. Secrets go into the host's secret store as Secret/Sensitive, never under a public prefix.
6. **Migrations are backward compatible**: expand, deploy, contract.
7. **Keep `docs/STATUS.md` current** in every slice PR.

## Working with other agents

Subagents and new sessions see the repo, not the conversation. Brief them with the stage (STATUS), the slice IDs, the branch, the files in scope and what done looks like. A subagent doesn't commit, push or merge unless told to. Verify what comes back.

## Merging (owner's rule)

- {{What Claude may do alone, e.g. enable auto-merge only on conflict-free PRs once checks are required.}}
- Merge conflicts go to the owner ({{GitHub handle}}); Claude never resolves them, rebases or force-pushes.
- Never bypass branch protection.
