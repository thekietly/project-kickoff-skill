# Operations runbook

What to do when production needs care. Keep it short and true; every "not yet" has a row in [SETUP.md](../SETUP.md).

## Backups and restore

| Store | Backup | Retention | Last restore test |
| --- | --- | --- | --- |
| {{Postgres (provider, region)}} | {{Point-in-time recovery / daily snapshot}} | {{7 days}} | {{dd/MM/yyyy or "not yet"}} |

Restore steps: {{exact commands or console path, into a separate branch or database first, never over production}}.

## Rollback

- **Code:** {{e.g. Vercel → Deployments → previous production deploy → Promote}}. Safe because migrations are expand-then-contract.
- **Migration:** never roll back a contract step with data loss; ship a forward fix. {{Who decides}}.

## Monitoring and alerts

| Signal | Tool | Alert goes to | Threshold |
| --- | --- | --- | --- |
| Server errors | {{error tracking}} | {{owner email / chat}} | {{new issue}} |
| Site down | {{uptime monitor or smoke test}} | {{…}} | {{2 failed checks}} |
| Spend | {{AI provider / host budget alert}} | {{…}} | {{monthly cap}} |

Logs and error reports carry no personal data or payloads.

## Incident response

1. Stabilise: roll back or disable the feature ({{flag or env var}}).
2. Record in a private issue: time found, impact, actions with timestamps.
3. Fix forward with a slice PR; add the lesson to `docs/STATUS.md` gotchas.

## Personal-data breach

| Law | Notify whom | Deadline |
| --- | --- | --- |
| {{Law}} | {{Regulator / affected users}} | {{e.g. 72 hours from awareness}} |

Contacts: {{owner, counsel, host support}}.
