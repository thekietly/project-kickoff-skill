# Setup and open work register

Everything **not done yet**. Pick an item, do it, tick it with the date in the same PR. Add a row whenever you leave something unfinished. Never write secret values here.

Last updated: {{dd/MM/yyyy}}.

## 0. Security fixes on existing configuration

| Done | Step | Where | Who |
| --- | --- | --- | --- |

## 1. Configuration not done yet

P0: production doesn't work without it. P1: a feature or workflow is degraded. P2: needed before the first real user.

| Done | Pri | Setting | Where | How / value | Unlocks | Who |
| --- | --- | --- | --- | --- | --- | --- |
| [ ] | P0 | {{SECRET_NAME}} (Secret) | {{Host → Settings → Environment Variables, Production}} | {{e.g. `openssl rand -hex 32`}} | {{feature}} | Owner |

## 2. Environment variable reference

| Name | Required | Where | Secret | Used by |
| --- | --- | --- | --- | --- |

## 3. Known gaps (built, with a limitation)

| Done | Gap | Fix | Where |
| --- | --- | --- | --- |

## 4. Remaining backlog

| Done | Item | What | Notes |
| --- | --- | --- | --- |

## 5. Open questions

| Done | Question | Who | Detail |
| --- | --- | --- | --- |

## 6. Future enhancements

| Idea | Why | Notes |
| --- | --- | --- |

## 7. Launch readiness (before the first real user)

Generated at kickoff from the data, law and hosting answers; delete rows that don't apply. All are P2 unless marked.

| Done | Item | Why (law / risk / ID) | Where |
| --- | --- | --- | --- |
| [ ] | Data inventory complete and reviewed | {{privacy law}} | [compliance/data-inventory.md](compliance/data-inventory.md) |
| [ ] | Privacy notice published (draft for counsel) | {{privacy law}} | {{/privacy}} |
| [ ] | Terms of service published | {{consumer / e-commerce law}} | {{/terms}} |
| [ ] | Consents separate, unticked, recorded with policy version | {{privacy law}} | {{sign-up}} |
| [ ] | Data-subject requests (export, delete) work end to end | {{privacy law}} | {{settings page}} |
| [ ] | Sub-processor agreements (DPAs) accepted for every service | {{privacy law}} | `docs/design/03-security-privacy.md` |
| [ ] | Impact assessment, if processing is high-risk or uses AI on personal data | {{law}} | {{docs/compliance/}} |
| [ ] | Backups on and one restore tested | Data loss | [runbooks/operations.md](runbooks/operations.md) |
| [ ] | Error alerts and uptime alerts reach a person | Silent outage | [runbooks/operations.md](runbooks/operations.md) |
| [ ] | Breach runbook filled with deadlines and contacts | {{privacy law}} | [runbooks/operations.md](runbooks/operations.md) |
| [ ] | Production security headers pass the smoke test | Web attacks | `.github/workflows/smoke.yml` |

