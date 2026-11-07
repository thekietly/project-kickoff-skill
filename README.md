# project-kickoff

A [Claude Code](https://claude.com/claude-code) skill that starts a new software project the right way. It interviews you, works out the rules the project must never break, and sets up the documents, reviewer agents, project skills and CI guardrails that keep design and security right from the first commit.

It is generalised from a real project, [seller-business-advisor](https://github.com/kietly-web/seller-business-advisor): a Vietnamese seller-analytics SaaS built slice by slice with security reviews on every risky change. Its lessons are written into the skill.

## What it does

1. **Reads what you already have:** a discovery doc, a PRD, notes, or an existing young repo.
2. **Interviews you**, a few multiple-choice questions at a time, only about what it couldn't infer: product and users, personal and third-party data, which countries' laws apply, stack and hosting, sign-in, AI use, external services, and how you like to work.
3. **Derives the rules:** 5–10 non-negotiables tied to a law or risk, IDs for requirements, stories, risks and open questions, and the decisions that need a record. It shows you these before writing anything.
4. **Writes the governance files** (below).
5. **Builds the project's own agents and skills:** a security and compliance reviewer whose checklist fits this project, a BA analyst, a `slice` workflow skill, and task skills only where a procedure is repeatable and easy to get wrong.
6. **Plans delivery in slices**, lists every secret and console step you'll need in a setup register from day one, and gives you a step-by-step guide for what only you can do.

## What a new project gets

| File | Purpose |
| --- | --- |
| `CLAUDE.md` | Rules every agent reads: non-negotiables, package rules, conventions, how we work, merging |
| `README.md` | What the project is, a folder map, a page list |
| `docs/STATUS.md` | Hand-off note: current stage, next slice, environment facts, gotchas |
| `docs/SETUP.md` | Everything not done: settings and secrets (where and how), security fixes, gaps, backlog, open questions, future ideas |
| `docs/case-study.md` | Decisions and trade-offs for business readers |
| `docs/discovery/`, `docs/design/`, `docs/adr/` | Requirement IDs, design pack, decision records |
| `.claude/agents/`, `.claude/skills/` | Reviewers and workflows tailored to the project |
| `.github/` | PR template with a required "What changed", CI (checks, dependency audit, secret scan), PR description check, post-deploy smoke test, Dependabot |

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
cp -R project-kickoff-skill/skills/project-kickoff ~/.claude/skills/
```

Start a new Claude Code session afterwards; skills load at session start.

## Use

In a new or empty folder, say something like:

- "Start a new project: a booking app for small clinics in Vietnam"
- "Help me plan an internal tool for our support team"
- "Here's our PRD, set up the repo" (attach or point to the file)
- "Add proper guardrails to this young repo"

## Layout

```text
skills/project-kickoff/
├── SKILL.md                 The workflow (6 phases) and working agreements
├── references/
│   ├── interview.md         Question bank, grouped, with why each matters
│   ├── derive.md            Answers → non-negotiables, IDs, design sections, ADRs, reviewers, skills
│   └── lessons.md           Hard-won lessons: security, platform, database, AI, process
└── assets/templates/        Files copied and filled into the new project
```

The CI templates assume Node and pnpm; the skill translates them for other stacks and re-pins every GitHub Action to a current commit SHA.

## Status

Version 0.1.0, not yet tested on a fresh project beyond the one it came from. Issues and suggestions are welcome.

## License

[MIT](LICENSE)
