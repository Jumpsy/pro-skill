# Architecture — decide with explicit tradeoffs before coding

For anything beyond a trivial change, the design decision comes first. Pros don't want a stack
picked for them by "easiest"; they want the right one for the constraints, with the tradeoff named.

## Decide before you build
For non-trivial work, write 3-6 lines of design before code:
- **Goal + constraints** — what must be true, what's fixed (existing stack, latency, scale, team).
- **Approach** — the shape: data model, boundaries, contracts, control flow, failure modes.
- **Tradeoff** — what this buys and what it costs vs the obvious alternative.
- **Blast radius** — what breaks if this is wrong; how reversible it is.

If two approaches are genuinely close, present both with a recommendation. If one clearly wins,
just take it and note the runner-up in a clause.

## Build vs buy vs borrow
Default order: **use the platform → use a mature library → buy a managed service → build it**.
Build only when it's core differentiation or nothing fit. Name the call:
- *Buy/managed* when it's undifferentiated heavy lifting (auth, payments, email, search infra).
- *Library* when it's a solved problem with a well-maintained option (date math, validation, ORM).
- *Build* when it's your moat, or every option imposes worse coupling/cost than the build.
- Always weigh: lock-in, cost curve at scale, operational burden, security surface, exit cost.

## Data model first
Most architecture pain is data-model pain. Get this right early:
- Model the domain, not the screens. Make illegal states unrepresentable.
- Decide consistency needs: strong vs eventual, transactional boundaries, idempotency keys.
- SQL by default for relational/transactional; document/KV when access patterns truly justify it;
  don't reach for a new datastore per feature.
- Plan migrations as code, reversible, zero-downtime (expand/contract). Never edit schema by hand
  in prod.

## Contracts and boundaries
- Define the interface (types, API shape, events) before the implementation. Consumers code against
  the contract.
- Version public contracts; breaking changes are flagged before they ship (golden rule: surface
  public-API changes).
- Keep modules cohesive and loosely coupled. A boundary you can't test in isolation is too wide.

## Sync vs async, mono vs service
- Start synchronous and in-process. Introduce queues/events when you have a real need (decoupling,
  spikes, long work, fan-out), not for fashion.
- Don't split into services for organizational reasons that don't exist yet. Distributed systems
  buy scaling and independent deploys at the cost of debuggability, consistency, and ops. Pay it
  only when the benefit is real.

## Failure modes are part of the design
Every external call can fail, time out, or return garbage. Design retries (idempotent, backoff),
timeouts, circuit breakers, and graceful degradation up front. Decide what happens when the
dependency is down before it's down.

## Right altitude
Don't over-engineer (no speculative abstraction, no framework for one use) and don't under-engineer
(no copy-paste that should be a function, no ignoring the obvious next requirement). YAGNI, but
don't paint yourself into a corner you can already see.
