# From answers to rules, risks, design and tooling

## Non-negotiables

A non-negotiable is a rule that would cause legal, security or trust damage if traded away for speed. Keep 5–10. Each must be testable, and each cites its source (law, requirement ID, risk ID). Derive them from the triggers below; drop any that don't apply.

| If the answers say… | Consider the non-negotiable… | Enforced by |
| --- | --- | --- |
| Real users possible (the default) | Production data and credentials never reach preview, development or test; tests and demos use synthetic data | Env-var target audit in `release-check`; no production values in the Development target; test fixtures are generated |
| Users upload files containing third parties' personal data | Third-party personal data is stripped on the user's device before upload; parsers keep only allowlisted columns | Allowlist test that fails the build if a personal-data header is mapped; server-side value scan as a last net |
| Multi-tenant | Tenant isolation is enforced by the database (row-level security), not only by app code; the app connects as a role that can't bypass it | A generated test suite that tries to read another tenant's rows for every tenant table |
| AI produces text users see | Every number shown is computed, never generated: the model writes `{{placeholders}}`, code fills values; output with a stray digit falls back to a template | Validator plus golden tests with adversarial inputs |
| AI output shown and an AI-labelling law exists (or as good practice) | Every AI output is labelled | UI review and a test |
| The app could act in another system | Nothing changes in the other system automatically; the user approves and performs every action | Design review; no write scopes requested |
| Competitor or third-party data wanted | No scraping; data is user-entered or from an approved API | No server-side fetch of user-supplied URLs |
| Data-localisation law is unclear | Storage stays behind a repository interface so the database can move | Lint rule or package boundary |
| Personal data held | Consents are separate, unticked and recorded with policy version | Tests on the consent ledger |

## IDs

Use stable prefixes and cite them everywhere (code comments only when non-obvious, tests, PRs, docs): `FR-01` functional requirements, `NFR-SEC` / `NFR-PRIV` / `NFR-PERF` non-functional, `US-01` stories with acceptance criteria, `R1` risks with likelihood, impact and mitigation, `Q-L1` legal / `Q-D1` data / `Q-T1` technical open questions.

## Design pack: pick only what applies

Write the "Always" sections at kickoff. Conditional sections are written by the first slice that needs them; the delivery plan names that slice, so no one writes a design for a feature that's months away.

| Section | Include when |
| --- | --- |
| 00 Overview and principles | Always |
| 01 Architecture (components, flows, packages, dependency direction) | Always |
| 02 Data model (schema, tenancy, keys, retention) | Any database; written by the first slice with a migration |
| 03 Security and privacy (threat model T1…, controls, sub-processor register, data-subject rights, breach timers) | Always |
| 04 Data import / parsing | Users upload or sync data |
| 05 Domain engine (calculations, rules, ranking) | Business logic beyond CRUD |
| 06 AI integration (payload, prompt versioning, validation, fallback, eval) | AI generates anything |
| 07 Infrastructure (hosting, environments, CI/CD, cron, observability) | Always |
| 08 Delivery plan (milestones, slices, backlog IDs) | Always |
| 09 Traceability (requirement → design → test) | Regulated or multi-person projects; update once per milestone |

## Compliance and operations paperwork

Real products need these regardless of BA documents; they are part of kickoff, not `/run-ba-analysis`.

| If the answers say… | Write at kickoff | Leave as a launch-readiness row in `docs/SETUP.md` |
| --- | --- | --- |
| Any personal data | `docs/compliance/data-inventory.md`, filled from the answers | Privacy notice, consents, rights requests, sub-processor agreements |
| Customers pay or sign up | | Terms of service |
| High-risk processing, sensitive data, or AI on personal data | | Impact assessment |
| Anything deployed | `docs/runbooks/operations.md` with the host's real backup and rollback paths | Restore test, alerts reaching a person, breach deadlines and contacts, security headers |

Legal texts are drafts for counsel, never advice. The slice that builds sign-up or settings writes the privacy notice, terms and rights-request flows; its PR ticks the row.

## Team size

More than one person writing code: add `.github/CODEOWNERS` (owner on migrations, auth, CI, `.claude/` and `CLAUDE.md`), require Code Owner review in branch protection, and say in CLAUDE.md merging rules who approves what. Solo: skip it.

## ADRs to write at kickoff

One file each, short: context, decision, consequences, alternatives considered. Typical first set: architecture shape (monolith with packages vs services), database and region (and how it stays swappable), where personal data is processed, auth library and sign-in methods, AI provider and the "AI explains, code decides" pattern, background jobs, email provider. A new external service always needs an ADR plus a sub-processor row before its code merges.

## Reviewers

Always generate `security-compliance-reviewer` (read-only). Its checklist comes from this project's non-negotiables, threat model and legal register, plus web basics (authz on every server action, no HTML injection, secrets server-only, dependencies pinned). Trigger it on slices that change: migrations or access control, auth, data import or parsers, AI payloads or prompts, new external services. Ask it for ranked findings with file:line, a concrete failure scenario and a fix, under ~400 words.

Don't generate `ba-analyst` at kickoff; the owner adds it with `/run-ba-analysis`.

## Project skills worth generating

| Skill | When | What it encodes |
| --- | --- | --- |
| `slice` | Always | Branch from main, build the slice, run checks, decide on review, update STATUS / SETUP / discovery IDs, PR with "What changed", merge per the owner's rules |
| `new-tenant-table` | Multi-tenant database | Schema, migration review (statement order), RLS enable and force, policies for each role, fixture rows for every tenant, regenerate isolation tests |
| `new-import-format` | Users import files | New versioned parser, allowlist only, fixtures with fake personal data proving it's dropped, "assumed" until real samples pass |
| `new-rule` | A rules or recommendation engine | Rule module, version bump, templates without figures, golden scenarios that fire and don't fire near the threshold |
| `release-check` | Anything deployed | Post-deploy smoke URLs, env-var audit (types, targets), migrations applied |

Generate only those with a real, repeatable, error-prone procedure. A skill nobody runs is noise.
