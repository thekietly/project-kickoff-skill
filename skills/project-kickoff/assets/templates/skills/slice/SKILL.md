---
name: slice
description: Build the next slice of {{Project}} end to end: pick it from docs/STATUS.md, branch, build with tests, run checks, get a security review when the slice is risky, update STATUS and SETUP, open the PR and merge under the owner's rules. Use whenever the owner says "start slice X", "continue the backlog", "next slice" or names backlog IDs.
---

# Build a slice

1. **Orient.** Read `docs/STATUS.md` (next slice, gotchas), `docs/SETUP.md` (open items touching this slice) and the backlog rows in `docs/design/08-delivery-plan.md`. Pull main.
2. **Branch.** `{{ID}}-short-kebab-slug`, at most 60 characters, named after the first backlog item.
3. **Build with tests.** Follow CLAUDE.md package rules. Test against the real database engine with synthetic data; add adversarial cases for anything touching personal data, AI output or user-supplied files.
4. **Check.** Run `{{check command}}` and `{{build command}}` before pushing.
5. **Review if risky.** If the slice changes migrations or access control, auth, data import, AI payloads or prompts, or adds an external service, run the `security-compliance-reviewer` agent on the diff. Fix should-fixes; record notes you don't fix in `docs/SETUP.md`.
6. **Update the record.** `docs/STATUS.md` (done, next, gotchas); `docs/SETUP.md` (new settings, secrets, gaps, ideas); `docs/discovery/discovery-summary.md` if scope changed (new IDs, never renumber); design docs or ADRs only if a contract or decision changed; README folder map if you added a folder, package or page.
7. **PR.** Title `{{ID}} short imperative description`; fill "What changed"; list every backlog ID.
8. **Merge** only as `CLAUDE.md` allows. Wait for CI if `main` isn't protected. Never resolve conflicts; hand them to the owner.
9. **Report** in plain language: what the user can now do, what the review found and fixed, what's still not verified, and what the owner must do next.
