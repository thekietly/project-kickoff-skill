---
name: run-ba-analysis
description: Add business-analysis documents to a project on request. Creates or refreshes docs/case-study.md (decisions and trade-offs for business readers) and installs a ba-analyst agent, backfilled from the project's ADRs, discovery summary, STATUS and merged PRs. Runs only when the owner invokes /run-ba-analysis; project-kickoff never creates these documents by itself.
disable-model-invocation: true
---

# Run BA analysis

Business-reader documents are opt-in. A real product needs its rules, discovery IDs, ADRs, STATUS and SETUP (project-kickoff writes those); it does not need a case study unless the owner wants one for stakeholders, a portfolio, a handover or a learning write-up. Run this only because the owner asked.

## Steps

1. **Read the project.** `CLAUDE.md`, `docs/STATUS.md`, `docs/SETUP.md`, `docs/discovery/discovery-summary.md`, every ADR in `docs/adr/`, the design overview, and merged PR titles and "What changed" sections (`gh pr list --state merged --limit 100 --json number,title,body`). If the project wasn't set up by project-kickoff, use whatever equivalents exist and say which are missing.
2. **Write or refresh `docs/case-study.md`** from [assets/case-study.md](assets/case-study.md):
   - Problem, users and success targets from the discovery summary.
   - Constraints from the non-negotiables and the legal register.
   - One decision-log row per ADR and per significant product or scope decision in merged PRs: the business driver, the trade-off accepted, a link to the record. Don't invent a driver the sources don't state; write "not recorded" and add a `Q-` row to `docs/SETUP.md`.
   - Lessons from `docs/STATUS.md` gotchas and security-review findings that changed a rule.
   - If the file exists, add only what's new and keep existing row numbers.
3. **Install the agent.** Copy [assets/ba-analyst.md](assets/ba-analyst.md) to `.claude/agents/ba-analyst.md`, filling `{{…}}` from `CLAUDE.md`. Skip if it already exists.
4. **Wire it into the project's workflow** so the case study stays current, skipping any line already present:
   - `CLAUDE.md` "Where things are": a row `docs/case-study.md | Decisions and trade-offs for business readers. Add a row when a slice makes a significant decision`; "How we work": a rule "Record significant decisions in `docs/case-study.md`."
   - `.github/pull_request_template.md`: a checklist item "Significant decisions added to `docs/case-study.md`".
   - `.claude/skills/slice/SKILL.md` "Update the record" step: add `docs/case-study.md` (significant decisions).
   - The `README.md` folder map: one line for the case study.
5. **Report** what was created or updated, the rows marked "not recorded", and that the new agent loads only in a new session.

To stop maintaining it later, delete `docs/case-study.md`, `.claude/agents/ba-analyst.md` and the lines added in step 4.
