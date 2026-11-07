# project-kickoff

A [Claude Code](https://claude.com/claude-code) skill that starts a new software project the right way. It interviews you, works out the rules the project must never break, and sets up the documents, reviewer agents, project skills and CI guardrails that keep design and security right from the first commit.

It is generalised from a real project, [seller-business-advisor](https://github.com/kietly-web/seller-business-advisor): a Vietnamese seller-analytics SaaS built slice by slice with security reviews on every risky change. Its lessons are written into the skill.

## What it does

1. **Reads what you already have:** a discovery doc, a PRD, notes, or an existing young repo.
2. **Interviews you** in about three rounds of multiple-choice questions. It always asks about the product, users, personal and third-party data, laws, AI and automation, because those decide the security rules. Stack, hosting, sign-in and working style start from a recommended setup you only change if you want to, and your working preferences are remembered for the next project.
3. **Derives the rules:** 5–10 non-negotiables tied to a law or risk, IDs for requirements, stories, risks and open questions, and the decisions that need a record. It shows you these before writing anything.
4. **Writes the governance files** (below), copied into place by a script so Claude only fills in content.
5. **Builds the project's own agents and skills:** a security and compliance reviewer whose checklist fits this project, a `slice` workflow skill, and task skills only where a procedure is repeatable and easy to get wrong.
6. **Plans delivery in slices**, lists every secret and console step you'll need in a setup register from day one, and gives you a step-by-step guide for what only you can do.

## What a new project gets

| File | Purpose |
| --- | --- |
| `CLAUDE.md` | Rules every agent reads: non-negotiables, package rules, conventions, how we work, merging |
| `README.md` | What the project is, a folder map, a page list |
| `docs/STATUS.md` | Hand-off note: current stage, next slice, environment facts, gotchas |
| `docs/SETUP.md` | Everything not done: settings and secrets (where and how), security fixes, gaps, backlog, open questions, future ideas, launch readiness |
| `docs/compliance/data-inventory.md` | Every kind of personal data: purpose, basis, location, retention, access |
| `docs/runbooks/operations.md` | Backups and restore, rollback, alerts, incident and breach response |
| `docs/discovery/`, `docs/design/`, `docs/adr/` | Requirement IDs, design pack, decision records |
| `.claude/agents/`, `.claude/skills/` | Reviewers and workflows tailored to the project |
| `.github/` | PR template with a required "What changed", CI (checks, Semgrep code scan, dependency audit, secret scan), PR description check, post-deploy smoke and security-header test, Dependabot, CODEOWNERS for teams |

## Install

**As a plugin** (Claude Code):

```bash
claude plugin marketplace add kietly-web/project-kickoff-skill
```

```bash
claude plugin install project-kickoff@project-kickoff
```

**Or manually**, for your user only:

```bash
git clone https://github.com/kietly-web/project-kickoff-skill.git
```

```bash
cp -R project-kickoff-skill/skills/project-kickoff project-kickoff-skill/skills/run-ba-analysis ~/.claude/skills/
```

Start a new Claude Code session afterwards; skills load at session start.

## Use

In a new or empty folder, say something like:

- "Start a new project: a booking app for small clinics in Vietnam"
- "Help me plan an internal tool for our support team"
- "Here's our PRD, set up the repo" (attach or point to the file)
- "Add proper guardrails to this young repo"

### Business-analysis documents (opt-in)

Kickoff writes only what a real product needs. If you want a case study of decisions and trade-offs for business readers, plus a `ba-analyst` agent that keeps it current, run `/run-ba-analysis` (`/project-kickoff:run-ba-analysis` when installed as a plugin) in the project. It backfills from the ADRs, discovery summary and merged PRs, and never runs unless you call it.

## Layout

```text
skills/project-kickoff/
├── SKILL.md                 The workflow (6 phases) and working agreements
├── references/
│   ├── interview.md         Question bank, grouped, with why each matters
│   ├── derive.md            Answers → non-negotiables, IDs, design sections, ADRs, reviewers, skills
│   └── lessons.md           Hard-won lessons: security, platform, database, AI, process
├── scripts/
│   ├── scaffold.sh          Copies templates into a project without overwriting
│   ├── check-placeholders.sh Lists unfilled {{…}} in what scaffold created
│   └── pin-actions.sh       Pins Actions to SHAs of releases at least 7 days old
└── assets/templates/        Files copied and filled into the new project
skills/run-ba-analysis/      Opt-in: case study and BA agent, only when you run it
```

The CI templates assume Node and pnpm; the skill translates them for other stacks. The scripts need bash, and `pin-actions.sh` needs a signed-in `gh`.

## Status

Version 0.2.0, not yet tested on a fresh project beyond the one it came from. Issues and suggestions are welcome.

## License

[MIT](LICENSE)
