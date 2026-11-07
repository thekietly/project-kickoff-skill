# Interview question bank

Ask with AskUserQuestion, up to 4 questions per call. Put the recommended option first and say why in its description. Skip anything already answered by material the owner gave you, and state what you inferred instead ("From your PRD I've assumed X; tell me if that's wrong").

**Ask risk, recommend the rest.** Rounds 1–3 are always asked because their answers decide the non-negotiables and the security work. Everything else starts from the recommended setup, and the owner changes only what they want. A typical kickoff is three rounds and about ten questions.

Before round 1, check memory for the owner's working preferences (merging, languages, branch format, process). If found, put them in the recommended setup as "from your last project" instead of asking again.

## Round 1: What and for whom

| Question | Why it matters | Typical options |
| --- | --- | --- |
| What does the product do, in one sentence, and what's the one outcome users come for? | Becomes the README line and the north-star metric | Free text via "Other", or offer 2–3 phrasings you inferred |
| Who are the users, and how many at launch? | Persona IDs; scale drives hosting, queue and plan choices | Just me / a handful of testers / tens to hundreds / thousands+ |
| Is this a learning project, an internal tool, or something real customers will use? | Sets how strict the defaults are. Learning projects that may get real users still follow full security and law | Real users possible (recommended default) / internal only / throwaway prototype |
| Where are the users, and which country's laws apply? | Privacy, data-localisation, AI, consumer and e-commerce law; UI language | Name the countries |

## Round 2: Data and risk

| Question | Why it matters | Typical options |
| --- | --- | --- |
| What personal data will you hold? | Drives consent, data inventory, retention, breach runbook, data-subject requests | None / account email and name only / customer records / sensitive (health, financial, children, ID numbers) |
| Will you touch other people's data (your users' customers, a marketplace's buyers, scraped data)? | Often the biggest legal risk; usually the answer is "strip it before it reaches us" | No / yes, via exports or uploads / yes, via an API |
| Is there more than one customer (tenant) sharing the system? | Tenant isolation must be enforced in the database, not only in code | Single user / multi-tenant (shops, teams, orgs) |
| Does money move, or are there payments? | PCI scope, fraud, audit log requirements | No / via a provider (Stripe and similar) / we handle card data (avoid) |

## Round 3: AI, automation and the recommended setup (one call)

| Question | Why it matters | Typical options |
| --- | --- | --- |
| Will AI generate anything users see? | AI-labelling laws, prompt injection, invented numbers, cost control | No / wording only, numbers computed by code (recommended pattern) / AI decides or acts |
| Will the app change anything in another system automatically (post, reprice, send)? | A common non-negotiable is "the user approves and performs every action" | No, user acts (recommended) / yes, with approval / yes, autonomously |
| Which parts of the recommended setup do you want to change? (multiSelect; list the setup in the question text) | Skips every default the owner is happy with | Keep it all (recommended) / stack and hosting / sign-in and services / how we work |

The recommended setup, adjusted to rounds 1–2 and memory:

- **Stack and hosting:** Next.js + Postgres monolith with packages; Vercel + Neon in the region nearest the users (or a local cloud if data-localisation law requires it); free tiers until launch; storage behind an interface so it can move.
- **Sign-in and services:** Google sign-in, linking only verified emails; AI provider Claude if AI is used; no other external services until a slice needs one (each then gets an ADR and a sub-processor row).
- **How we work:** lean (slices, CI as the gate, review only risky slices); Claude commits, opens PRs and enables auto-merge on conflict-free PRs once checks are required; the owner resolves conflicts; branches `ABC-123-short-slug` ≤ 60 chars, no brackets or colons; synthetic data until real anonymised samples exist; UI in the users' language, docs in English; solo developer.

## Follow-ups: only the parts the owner wants to change

### Stack and hosting

| Question | Why it matters | Typical options |
| --- | --- | --- |
| Preferred stack? | ADR-001 | Next.js + Postgres monolith / existing stack / let Claude choose |
| Hosting and region? | Latency, data location, legal transfer rules | Vercel + Neon nearest region / AWS / a local cloud for data-localisation |
| Budget limits? | Free tiers limit cron frequency, branches, commercial use | Free tiers until launch / small monthly budget / no constraint |
| Must the data be able to move to another provider or country later? | Keep storage behind an interface; avoid vendor-only features | Yes, keep swappable (recommended when law is unclear) / no |

### Sign-in and services

| Question | Why it matters | Typical options |
| --- | --- | --- |
| How should users sign in? | Auth library, email provider, account-linking risks | Google only / Google + email-password / email-password only / company SSO |
| Which AI provider? | Sub-processor, data terms, cost | Claude (Anthropic) / other / undecided |
| Which external services will you use (email, payments, maps, analytics, error tracking)? | Each is a sub-processor: ADR plus register row before code merges | List them |

### How we work

| Question | Why it matters | Typical options |
| --- | --- | --- |
| How much process? | Lean saves time; thorough suits regulated work | Lean (recommended) / thorough: review everything |
| What may Claude do without asking? | Written into CLAUDE.md merging rules | Commit and open PRs / also enable auto-merge on conflict-free PRs / also merge after green CI / ask every time |
| How many people will write code? | More than one adds CODEOWNERS and required reviews | Just me / 2–5 / more |
| UI language, documentation language, and branch/ticket format? | Separate decisions; CI often interpolates branch names | e.g. "UI Vietnamese, docs English, `ABC-123 description`" |
| Do you have real sample data, or should we generate synthetic data? | Parsers and demos built on assumptions must stay marked "assumed" | Real anonymised samples / synthetic only for now |

## After the interview

Summarise back in 5–8 bullets ("Here's what I'll build on…") and ask for corrections before writing files. Record any answer that changes later work in `CLAUDE.md`, an ADR or `docs/STATUS.md`, so the next session doesn't depend on this chat. Save the owner's working preferences to memory so the next kickoff skips them.
