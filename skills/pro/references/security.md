# Security — threat-model as you build, not after

Security is a design input. Reason about the attacker while you write the code, then run a
deliberate pass before shipping. Use the installed `security-review` / `security-scanning` skills
for depth.

## Threat-model the change (cheap, continuous)
For each change touching input, auth, data, or external calls, ask:
- **What's the trust boundary** this crosses? Where does untrusted data enter?
- **Who's the attacker** and what do they want? (data, money, account, compute, lateral movement)
- **STRIDE quick pass:** Spoofing, Tampering, Repudiation, Info disclosure, DoS, Elevation —
  which apply here?
- **What's the blast radius** if this one thing is compromised?

## Input and injection
- Validate and normalize all external input at the boundary; reject by default, allowlist not
  denylist.
- **Parameterize every query** — no string-built SQL/NoSQL/shell/LDAP. ORMs don't excuse raw
  concatenation.
- Encode output for its context (HTML, attribute, JS, URL) to kill XSS. No `dangerouslySetInnerHTML`
  / `innerHTML` with user data.
- No user input into `eval`, shell, deserialization, file paths (path traversal), or SSRF-able
  fetches without strict allowlisting.

## AuthN / AuthZ
- Authenticate at the edge; **authorize on every request and every object** (no IDOR — check the
  caller owns/may access the specific resource, not just that they're logged in).
- Least privilege everywhere: tokens, DB roles, service accounts, CORS, scopes. Default-deny.
- Sessions: secure + httpOnly + sameSite cookies, rotation, sane expiry. Don't roll your own crypto
  or auth when a mature provider fits (`stack-and-infra.md`).

## Secrets
- Never in source, never in the repo, never in logs, never echoed back, never committed. `.env` is
  git-ignored; verify before commit.
- Use the platform's secret manager in real environments; `.env` is for local only.
- If a secret passed through chat or a screen-share, treat it as burned — rotate it.
- Scan the project and git history for key-shaped strings before shipping.

## Supply chain
- Vet new dependencies: maintenance, popularity, transitive weight, known CVEs. Pin and lock.
- Run the audit (`npm audit` / `pip-audit` / equivalent) and the installed `deps-audit` /
  `supply-chain-risk-auditor` skills. Don't add a 50-dep package for a 10-line job.

## Web hardening baseline
HTTPS only, security headers (CSP, HSTS, X-Content-Type-Options, frame-ancestors), CSRF protection
on state-changing requests, rate limiting on auth and expensive endpoints, no stack traces or
internal detail leaked to clients.

## The pass before "done"
- No secrets committed (source + history scanned).
- Every state-changing / data-reading path checks authz.
- Input validated; queries parameterized; output encoded.
- Dependencies audited; sensitive data encrypted at rest/in transit.
- If a `security-review` skill is installed, invoke it for a deeper pass.
- Output a tight report: what was checked, residual risk, and any required action (e.g. rotate key).
