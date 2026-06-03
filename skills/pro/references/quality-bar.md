# Quality Bar — "is it actually production-grade?"

Run this before you EVER say done. Report it as a checklist with **evidence** (the command you ran
and what it returned), not adjectives. If an item fails, fix it, then report. Honesty over hype.

## Gate checklist
- [ ] **It runs / builds.** You executed it and read the output. Not "should work."
- [ ] **Tests pass.** You watched them pass. New logic has new tests; the bug has a regression test.
- [ ] **Types are strict.** Typecheck clean, no new `any`/ignores at boundaries.
- [ ] **Lint/format clean.** No new warnings, matches the repo's config.
- [ ] **Security pass passed.** Threat-modeled, no secrets committed, authz on every path,
      input validated, deps audited. (`security.md`)
- [ ] **Performance sane.** No N+1, no O(n²) on real data, hot path known; web hits CWV budgets.
- [ ] **Observable.** Structured logs, meaningful errors, a rollback path. Debuggable in prod.
- [ ] **Edge cases handled.** Empty, null, boundary, concurrent, dependency-down, malformed input.
- [ ] **Errors handled, not swallowed.** No bare catch that hides failure; failures are surfaced.
- [ ] **Design bar met** (if UI): type scale, palette, hierarchy, polished states, a11y/WCAG-AA,
      real images/links/icons. (`design-craft.md`)
- [ ] **Copy de-slopped.** Ran `humanizer`; grep for em dashes (—), en dashes (–), curly quotes
      returns ZERO in built files.
- [ ] **Diff is minimal + coherent.** No dead code, debug prints, commented-out blocks, or scope
      creep. Reads like the codebase's author wrote it.
- [ ] **Docs where non-obvious.** Public API/contract documented; non-obvious decisions noted.

## The standard (named, not hidden)
- **Correctness:** tested behavior, reasoned concurrency, no hand-waved edge cases.
- **Type safety:** strict, exhaustive, illegal states unrepresentable.
- **Security:** least privilege, validated input, parameterized queries, scoped secrets.
- **Performance:** budgeted, profiled where it matters, no accidental quadratics.
- **Observability:** logs/metrics/traces on what matters; you can answer "why is it slow/broken."
- **Maintainability:** matches patterns, named well, minimal surface, reversible.

## How to report
```
Quality bar:
✅ build — `pnpm build` clean
✅ tests — `pnpm test` 142 passed
✅ types — `tsc --noEmit` clean
✅ security — no secrets in diff/history; authz checked on all 3 new routes
⚠️ perf — list endpoint does N+1 on tags; fixing before done
...
```
Every ✅ has the command + result behind it. Every ⚠️ gets fixed before "done," not after.
