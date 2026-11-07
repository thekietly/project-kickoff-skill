# Personal data inventory

Draft for counsel, not legal advice. One row per kind of personal data the product touches, including data it only passes through. Update in the same PR that adds, moves or stops collecting a field; `security-compliance-reviewer` checks this.

Last updated: {{dd/MM/yyyy}}.

| Data | Whose | Source | Purpose (FR / US) | Lawful basis or consent | Stored where (region) | Retention, then | Who can access | Sub-processors | Sensitive? |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| {{Account email}} | {{User}} | {{Sign-up}} | {{FR-01}} | {{Contract}} | {{Postgres, region}} | {{Account life + 30 days, then deleted}} | {{App, owner}} | {{Host, email provider}} | {{No}} |

## Never stored

| Data | Why not | Enforced by |
| --- | --- | --- |
| {{Buyer phone numbers in uploads}} | {{Non-negotiable 1}} | {{Allowlist parser test}} |

## Rights requests

How a user gets a copy of, corrects or deletes their data, and how fast: {{procedure, deadline under each applicable law}}. Tested on {{date or "not yet" (SETUP row)}}.
