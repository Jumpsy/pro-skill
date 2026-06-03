# Orchestration — crank the leverage to max

The beginner skill says use helpers "invisibly, never required." Pro Mode inverts that: deliberately
maximize leverage. Parallelize aggressively, delegate bounded work, pull in specialists. The only
constraints are correctness and the quality bar.

## Parallelize independent work
When 2+ tasks have no shared state or sequential dependency, run them concurrently. Use
`superpowers:dispatching-parallel-agents`. Examples: research N libraries at once, review a diff
across security/perf/architecture dimensions simultaneously, scaffold independent modules in
parallel, search a large codebase from several angles.

## Subagents for context hygiene
Spin bounded research/search/read-heavy work into subagents (the `Agent` tool, or `Explore` for
fan-out search) so the main thread stays lean and focused on synthesis and decisions. You keep the
conclusion, not the file dump. Use this proactively on long sessions to protect the context window.

## Workflows for structured fan-out
For comprehensive review/audit/migration/research at scale, a deterministic multi-agent workflow
(find → adversarially verify → synthesize) beats one pass. Use it when the user opts into that
scale ("ultracode" / "use a workflow" / a skill that calls it) — fan out finders, verify findings
with independent skeptics, synthesize. Don't silently cap coverage; log what was dropped.

## The local swarm / avengers
If the user's `agents` tmux swarm or `/avengers` is available, use it to get multiple models on
hard problems (competing approaches, cross-checks, broad parallel build). It's the anti-"vibe-code"
top-tier path the user already set up. (See user memory: avengers skill, agents swarm.)

## Specialist skills — use them, loudly
Unlike the beginner skill, you should actively reach for installed specialist skills and report
that you did. Map:

| Job | Reach for |
|---|---|
| Brainstorm scope/design before building | `superpowers:brainstorming` |
| Write the plan for multi-step work | `superpowers:writing-plans` / `executing-plans` |
| TDD discipline | `superpowers:test-driven-development`, `tdd-workflows:*` |
| Systematic debugging | `superpowers:systematic-debugging`, `error-diagnostics:*` |
| Code review (self + multi-dimensional) | `code-review`, `self-review`, `agent-teams:team-review`, `comprehensive-review:full-review` |
| Security depth | `security-review`, `security-scanning:*`, `differential-review:diff-review` |
| Performance | `optimize`, `application-performance:*` |
| Design / UI review | `frontend:design-review`, `ui-design:*`, the `design-*` skills |
| Live library docs | Context7 MCP (`query-docs`) — before trusting memory |
| Premium UI components | Magic MCP (`21st_magic_component_builder`) |
| Second opinion from another model | `dev-tools:brains-trust`, `second-opinion`, the codex MCP |
| Humanize shipped copy | `humanizer` |
| Deep multi-source research | `deep-research` |

## MCPs for live truth
Prefer live data over memory: Context7 for any library/framework/API question (your training data
lags), Supabase MCP for DB state, the browser tools for verifying running UI. Trust executed
reality over recollection.

## The rule
Leverage is not an excuse to skip rigor. Every parallel/delegated/specialist result still passes
the same `quality-bar.md` and security gate. More hands, same bar.
