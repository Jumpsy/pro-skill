# Ship & Operate — green pipeline, reviewable diff, safe rollout, live ops

Shipping isn't `git push`. It's a reviewable change, a green pipeline, a safe rollout, and the
ability to know it's healthy and undo it.

## Reviewable diff
- One coherent change per PR. Small enough to actually review; split unrelated work.
- Clear title + body: what changed, why, how it was verified, risk + rollback. No AI-slop, no
  em dashes (golden rule 8).
- Self-review first (`engineering-rigor.md`): read your own diff as a hostile reviewer before asking
  anyone (or any agent) else.
- Conventional commits / the repo's existing style. Co-author trailer if the repo uses one.

## Green pipeline required
CI runs lint, typecheck, full test suite, build, and security/dep audit on every PR. Green is a
merge precondition, not a nicety. Preview deploy for anything user-facing. Pinned toolchain,
reproducible build.

## Safe rollout
- Migrations: expand → deploy → migrate → contract. Never a destructive schema change in one shot.
- Prefer progressive delivery for risky changes: feature flag, canary, or staged rollout. Decouple
  deploy from release.
- Know the **rollback** before you ship: revert path, previous artifact, `vercel promote` / image
  pin / DB down-migration. A change you can't roll back is a change you reason about twice.
- Backward compatibility across the deploy window (old and new code run simultaneously) — don't
  break in-flight requests or consumers.

## Operate it
- Confirm it's healthy after deploy: check logs, error rate, latency, the key metric. Don't
  fire-and-forget.
- Alerts tied to SLOs (error budget), not noise. On-call should get woken for real problems only.
- Structured logs with correlation IDs, error tracking wired (Sentry/equiv), traces on critical
  paths. You can answer "what happened to request X" after the fact.
- A runbook/PROGRESS note for anything non-obvious or in-flight, so the next session (or person)
  resumes cleanly.

## Releases
For shippable artifacts, use the installed `release` / `github-release` skill: changelog from the
diff, semver, tag, notes that read like a human wrote them.

## Incident-ready
If something's on fire, switch to the incident posture: stabilize first, communicate, root-cause
after. Use `incident-response:*` / `smart-fix` skills. Blameless postmortem with concrete
follow-ups for anything user-impacting.
