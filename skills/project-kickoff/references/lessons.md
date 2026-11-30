# Lessons learned

From a real project built slice by slice in two days with security reviews on risky slices. Each lesson cost time once; copy the relevant ones into the new project's `docs/STATUS.md` gotchas.

## Security and privacy

- **Adversarial tests find what happy paths don't.** A product name containing `"` (for example `Tivi 32"`) shifted later rows' buyer names and phone numbers into a kept column in a hand-written CSV reader. Only open a quoted field at the start of a cell, and reject rows wider than the header.
- **Files you give users are an attack surface.** CSV templates opened in Excel run cells starting with `= + - @` as formulas. Prefix those with `'`.
- **Safety checks need false-positive tests too.** A 10-digit seller SKU looked like a phone number and would have locked a shop out of uploads.
- **Language-aware validation needs native-language cases.** Full-width digits (`５`), other scripts' digits and number words slipped past a digit check; a first fix then rejected the ordinary word for "rate" because it contained the word for "billion". Normalise Unicode (NFC) before checking.
- **Pseudonymous is not anonymous.** Salted hashes of low-entropy IDs can be brute-forced by whoever holds the salt; treat them as personal data in the inventory.
- **OAuth account linking can enable takeover.** Only link a social login to an existing account whose email is verified. Keep only the profile fields you need (drop the photo); encrypt stored OAuth tokens.
- **Two-factor can be bypassed by social sign-in** when the 2FA plugin checks only password sign-in. Check this before shipping a 2FA UI.
- **Secret values in a module a page imports can reach the browser bundle.** Read secrets only in server-only modules; let pages read presence flags.
- **Concurrent requests bypass "check then insert" rate limits.** Take an advisory lock, count, and reserve a row before the expensive call (for example a paid AI call); count failed attempts too.
- **Never hold a database transaction open during a network call** (AI, email, payments). Reserve, call, then finish in a second short transaction.

## Platform and configuration

- **Integrations inject readable secrets.** A database integration created `DATABASE_URL` as a readable (not write-only) variable holding the owner password, and the hosting platform refused to convert integration variables to Secret. Plan from day one: a non-owner runtime role, your own Secret variables, no production credentials in the Development target.
- **Check platform settings through the CLI or API, not memory.** A project silently had the wrong framework preset and output directory, publishing source files.
- **A build passing doesn't prove pages render.** A production home page returned 500 because a signed-out page still loaded the auth config, which threw without production env vars. Add a post-deploy smoke test that fetches key pages, and make public pages degrade when optional config is missing.
- **Know how your host reports deploys.** Vercel reports to GitHub through commit statuses, not Deployments, so `deployment_status` triggers never fired; trigger on `status`.
- **Free tiers have hidden limits.** Hobby cron runs at most daily; database previews per PR hit branch caps; OAuth providers allow no wildcard redirect URIs, so previews can't use social sign-in.
- **Branch protection off means auto-merge merges immediately**, before CI. Wait for CI by hand until checks are required.
- **New package managers block recent releases and unapproved build scripts** (pnpm minimum release age, `allowBuilds`). Pick versions at least a week old; approve build scripts explicitly.
- **Semgrep's default rules block weak package-manager config.** It fails on a Dependabot file with no `cooldown` (use `default-days: 7` per ecosystem) and on a `pnpm-workspace.yaml` without `blockExoticSubdeps: true` and `trustPolicy: no-downgrade`. Set all three in the first app slice, next to `minimumReleaseAge` and `onlyBuiltDependencies`.
- **A secret scan can fail without any secret.** gitleaks-action lists the pull request's commits through the GitHub API; with a workflow token limited to `contents: read` it fails with "Resource not accessible by integration". Give the secret-scan job `pull-requests: read`.
- **Synthetic secrets in tests trip the secret scan, in every commit of the PR.** gitleaks scans each commit in the PR range, so fixing the line later doesn't clear it. Use obviously fake values marked `// gitleaks:allow` from the start (e.g. `"FAKE-test-only-…"`), and for a finding already committed add its fingerprint `<commit>:<file>:<rule>:<line>` to `.gitleaksignore` with a comment saying who reviewed it. Never ignore a whole rule or path.
- **Semgrep blocks `console.log(x, …)` with a non-literal first argument** (format-string rule), even in dev scripts. Write template-string output (`process.stdout.write(\`…\`)`) instead.
- **CI on an empty repo fails for the wrong reason.** The kickoff PR has no `package.json`, so install, lint and audit fail. Guard those jobs with `hashFiles('package.json') != ''` and remove the guard in the first app slice.
- **Tooling lags new compiler majors.** typescript-eslint (used by eslint-config-next) refused TypeScript 7.0, so lint crashed. Pin the previous major (6.x) until the linter supports the new one.
- **A CSP nonce needs dynamic rendering.** A per-request nonce set in Next.js middleware/proxy only reaches pages rendered per request; a statically prerendered page has no nonce and its scripts are blocked. Call `await connection()` in the root layout, and check in a browser that every script carries the nonce.
- **Public-by-design config can look like a secret.** Firebase's web `apiKey` matches a "no API keys in public env names" check. Use an exact-name allowlist with a written reason and restrict the key by HTTP referrer, rather than renaming it to slip past the pattern.

## Database and migrations

- **Read every generated migration.** The ORM's generator once added a composite foreign key before its unique key, and later a primary key before the column it used. Reorder by hand.
- **One statement per migration chunk** when the migrator sends chunks as prepared statements.
- **Database types have limits code doesn't.** `numeric(8,2)` can't hold Infinity; clamp or store a sentinel and test the edge.
- **Test against a real database engine** (an in-process Postgres such as PGlite works) so row-level security and SQL are actually exercised; never mock the database.
- **Expand, deploy, contract.** The host may deploy code before or after migrations run, so add first and remove in a later release.

## AI features

- **Let code compute every figure; let the model write words with placeholders.** Validate placeholders, digits in any script, number words, promises, markup and language; fall back to a static template per card.
- **The product must work with no AI** (outage, refusal, no key): template mode.
- **Keep paid evals off the default CI path** (label-gated or nightly) with a separate key and spend limit; run the offline validation on every change.
- **Build the model input in one place with a strict schema and an allowlist of fact keys**, so no new field reaches the provider without review.

## Process

- **A shared hand-off note (STATUS) and an open-work register (SETUP) beat chat history.** New sessions and agents read the repo, not the conversation.
- **Ship slices with a security review only where risk is**; the reviews caught real issues in almost every risky slice.
- **Writing the trade-off down changes the decision.** Writing the scenarios and each ADR's alternatives refined several rules.
- **Verify agent reports.** A subagent's summary is a claim; check the diff or rerun the tests.
- **The shell is often zsh**: unquoted variables holding several words don't split; loop or use `xargs`.
- **Agents and skills added mid-session load only in a new session.**
