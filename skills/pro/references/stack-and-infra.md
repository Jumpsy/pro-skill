# Stack & Infra — pick by constraints, wire it properly

The beginner advisor names "the easy free one." You pick by constraints (scale, latency, cost,
team, lock-in) and wire it to production standard. Confirm current setup details against live docs
(Context7 / provider docs) before relying on exact commands — they drift.

## Decision criteria (apply to every infra choice)
Scale and access patterns · latency/throughput targets · consistency needs · operational burden ·
cost curve at real volume · vendor lock-in and exit cost · security surface · team familiarity.
State the one that drove the pick.

## Datastore
- **Relational/transactional → Postgres** (default). Mature, transactional, JSON when you need it,
  great tooling. Managed: Supabase, Neon, RDS, Cloud SQL.
- **Document/KV** only when access patterns truly justify it (high-write, schemaless, edge).
- **Realtime/reactive** → Convex, Supabase Realtime, or a pub/sub layer on Postgres.
- **Cache/queue** → Redis. **Search** → Postgres FTS first, then Meilisearch/Elastic/Typesense.
- **Vector** → pgvector first; dedicated (Pinecone/Qdrant/Weaviate) when scale or features demand.
- Migrations are code: reversible, reviewed, zero-downtime (expand → migrate → contract).

## Auth
- Buy it: Clerk, Supabase Auth, Auth0, WorkOS (enterprise/SSO). Don't hand-roll password storage,
  session crypto, or OAuth flows. Enforce object-level authz yourself regardless of provider
  (`security.md`).

## Hosting / runtime
- **Web/edge app** → Vercel, Netlify, Cloudflare. **Containers** → Fly.io, Railway, Render, ECS,
  Cloud Run. **K8s** only when you have the ops maturity and a reason. Pick the lowest-ops option
  that meets the scale need.

## Async / background work
- Queues/jobs: the platform's queue, Redis-backed (BullMQ), SQS, or a durable workflow engine
  (Temporal) for long-running, multi-step, must-not-drop processes. Idempotent handlers, DLQs,
  visibility into retries.

## LLM / AI features
- Default to the latest, most capable Claude models for app-building (`claude-opus-4-8`,
  `claude-sonnet-4-6`, `claude-haiku-4-5`). Use the `claude-api` skill — include prompt caching,
  proper tool use, streaming, and cost/latency budgeting. Keep keys in secrets, never client-side.

## CI/CD
- Pipeline runs lint, typecheck, tests, build, security/dep audit on every PR; green is required to
  merge. Reproducible builds, pinned toolchain, preview deploys for review. (`ship-and-operate.md`)

## Observability (not optional)
- Structured logging (JSON, correlation IDs), error tracking (Sentry or equiv), metrics + traces
  (OpenTelemetry) on the paths that matter, dashboards, and alerts tied to SLOs. You should be able
  to answer "what's slow and why" without redeploying.

## MCPs and live tooling
Wire MCPs for leverage: Context7 (live docs — use before trusting memory on any library/API),
Supabase, Magic (UI), GitHub, Slack/Gmail, etc. Route all keys through secrets (`security.md`).
