# Engineering Rigor — tests, types, debugging, review

This is the floor that separates production-grade from "it ran on my machine." Lean on the
installed `superpowers` process skills; they encode the discipline.

## Test-driven by default
Use `superpowers:test-driven-development`. For any non-trivial logic:
1. **Red** — write the failing test that specifies the behavior. Watch it fail for the right reason.
2. **Green** — minimal code to pass.
3. **Refactor** — clean up under green.

- A **bug fix starts with a failing test** that reproduces the bug. No repro test, no fix.
- Test behavior and contracts, not implementation details. Tests should survive refactors.
- Cover the edges that bite: empty, null, boundary, concurrency, failure of dependencies, malformed
  input. Coverage % is a smell detector, not a goal — chase untested branches that matter.
- Test pyramid: many fast unit tests, fewer integration, a thin layer of E2E on critical paths.
- Tests must be deterministic. No sleeps-as-sync, no order dependence, no shared mutable fixtures.

## Type safety as a tool, not a tax
- Strict mode on (`strict: true`, `--strict`, equivalent). No loosening it to make errors go away.
- No `any` at boundaries, no blanket `// @ts-ignore` / `# type: ignore` — if you suppress, comment
  why and scope it to one line.
- Encode invariants in types: make illegal states unrepresentable (discriminated unions, branded
  types, non-empty types, exhaustive switches). Push errors to compile time.
- Validate at the edges (parse, don't validate): untyped external input becomes typed internal data
  at the boundary, once.

## Debugging is systematic, not vibes
Use `superpowers:systematic-debugging`. Form a hypothesis, find the smallest reproduction, gather
evidence, isolate by bisection, confirm the root cause, fix, then add the regression test. Don't
shotgun changes hoping one sticks. Read the actual error and the actual code path.

## Verify before claiming
Use `superpowers:verification-before-completion`. Run the command, read the output, then state the
result. "Tests pass" requires you to have seen them pass. If something is skipped or flaky, say so.

## Self-review before handoff
Use `superpowers:requesting-code-review` / the installed `code-review` and `self-review` skills
before declaring done or opening a PR. Read your own diff as a hostile reviewer: dead code,
leftover debug, missing tests, broadened types, unhandled errors, naming, scope creep. The diff
should be minimal and tell one coherent story.

## Refactor with a net
Refactor only under green tests. Keep behavior identical; change structure. If there's no test
covering what you're about to refactor, add it first.
