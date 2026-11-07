# Interview question bank

Ask in batches of up to 4 with AskUserQuestion. Put the recommended option first and say why in its description. Skip anything already answered by material the owner gave you, and state what you inferred instead ("From your PRD I've assumed X; tell me if that's wrong").

Order: batch 1 shapes everything else, so ask it first. Later batches depend on earlier answers; drop questions that no longer apply.

## Batch 1: What and for whom (always)

| Question | Why it matters | Typical options |
| --- | --- | --- |
| What does the product do, in one sentence, and what's the one outcome users come for? | Becomes the README line and the north-star metric | Free text via "Other", or offer 2–3 phrasings you inferred |
| Who are the users, and how many at launch? | Persona IDs; scale drives hosting, queue and plan choices | Just me / a handful of testers / tens to hundreds / thousands+ |
| Is this a learning project, an internal tool, or something real customers will use? | Sets how strict the defaults are. Learning projects that may get real users should still follow full security and law | Real users possible (recommended default) / internal only / throwaway prototype |
| Where are the users, and which country's laws apply? | Privacy, data-localisation, AI, consumer and e-commerce law; UI language | Name the countries |

## Batch 2: Data and risk

| Question | Why it matters | Typical options |
| --- | --- | --- |
| What personal data will you hold? | Drives consent, data inventory, retention, breach runbook, data-subject requests | None / account email and name only / customer records / sensitive (health, financial, children, ID numbers) |
| Will you touch other people's data (your users' customers, a marketplace's buyers, scraped data)? | Often the biggest legal risk; usually the answer is "strip it before it reaches us" | No / yes, via exports or uploads / yes, via an API |
| Is there more than one customer (tenant) sharing the system? | Tenant isolation must be enforced in the database, not only in code | Single user / multi-tenant (shops, teams, orgs) |
| Does money move, or are there payments? | PCI scope, fraud, audit log requirements | No / via a provider (Stripe and similar) / we handle card data (avoid) |

## Batch 3: Stack and hosting

| Question | Why it matters | Typical options |
| --- | --- | --- |
| Preferred stack, or should I choose? | ADR-001 | Next.js + Postgres monolith (recommended for one-person teams) / existing stack / let Claude choose |
| Hosting and region? | Latency, data location, legal transfer rules | Vercel + Neon in the users' nearest region / AWS / a local cloud for data-localisation |
| Budget limits? | Free tiers limit cron frequency, branches, commercial use | Free tiers until launch / small monthly budget / no constraint |
| Must the data be able to move to another provider or country later? | Keep storage behind an interface; avoid vendor-only features | Yes, keep swappable (recommended when law is unclear) / no |

## Batch 4: Sign-in, AI and integrations

| Question | Why it matters | Typical options |
| --- | --- | --- |
| How should users sign in? | Auth library, email provider, account-linking risks | Google only / Google + email-password / email-password only / company SSO |
| Will AI generate anything users see? | AI-labelling laws, prompt injection, invented numbers, cost control | No / wording only, numbers computed by code (recommended pattern) / AI decides or acts |
| Which AI provider? | Sub-processor, data terms, cost | Claude (Anthropic) / other / undecided |
| Which external services will you use (email, payments, maps, analytics, error tracking)? | Each is a sub-processor: ADR plus register row before code merges | List them |
| Will the app change anything in another system automatically (post, reprice, send)? | A common non-negotiable is "the user approves and performs every action" | No, user acts (recommended) / yes, with approval / yes, autonomously |

## Batch 5: How you want to work

| Question | Why it matters | Typical options |
| --- | --- | --- |
| How much process? | Lean saves time; thorough suits regulated work | Lean: slices, CI as gate, review only risky changes (recommended) / thorough: review everything |
| What may Claude do without asking? | Written into CLAUDE.md merging rules | Commit and open PRs / also enable auto-merge on conflict-free PRs / also merge after green CI / ask every time |
| Who resolves merge conflicts? | Avoids silent bad merges | Owner only (recommended) / Claude |
| UI language and documentation language? | Two separate decisions; mixing them creates churn | e.g. "UI Vietnamese, docs English" |
| Commit, branch and ticket conventions? | CI often interpolates branch names; keep refs safe | `ABC-123 short description`, branch ≤ 60 chars, no brackets or colons |
| Do you have real sample data, or should we generate synthetic data? | Parsers and demos built on assumptions must stay marked "assumed" | Real anonymised samples / synthetic only for now |

## After the interview

Summarise back in 5–8 bullets ("Here's what I'll build on…") and ask for corrections before writing files. Record any answer that changes later work in `CLAUDE.md`, an ADR or `docs/STATUS.md`, so the next session doesn't depend on this chat.
