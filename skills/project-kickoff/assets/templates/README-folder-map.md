## Folder map

```text
{{project}}/
├── README.md            What the project is and how the folders fit together
├── CLAUDE.md            Rules for anyone changing the code
├── {{app folders}}      {{one line each}}
├── docs/                Everything written down (index: CLAUDE.md "Where things are")
│   ├── STATUS.md        Current stage and next slice
│   ├── SETUP.md         Everything not done yet
│   ├── discovery/       Requirement, story, metric and risk IDs
│   ├── compliance/      Personal-data inventory and compliance drafts
│   ├── runbooks/        Backups, rollback, alerts, incidents
│   ├── design/          Design pack
│   └── adr/             Decision records
├── .github/             CI, PR template, dependency updates
└── .claude/             Project reviewers (agents) and workflows (skills)
```
