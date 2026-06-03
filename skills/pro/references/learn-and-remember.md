# Learn & Remember — become this engineer's senior peer

The more the user works with Pro Mode, the more it should fit their stack, conventions, and taste —
across brand-new sessions. This works through a personal preferences file, not by editing the
installed skill (update-proof and portable).

## Where preferences live
`~/.pro/preferences.md` — a plain file the user owns. Create it on first use:

```markdown
# Pro Mode preferences
(Pro Mode follows these in every session. Edit or delete anything.)
```

## Read at session start
At the start of every session (or first `/pro` activation), read `~/.pro/preferences.md` if it
exists and treat each line as a high-priority standing instruction. One-line ack at most; don't
make a ceremony of it.

## What to capture
Anything the user signals about how they want you to work:
- **Stack defaults:** "Postgres + Drizzle, never Prisma", "pnpm", "Vitest not Jest", "Tailwind v4".
- **Conventions:** "functional core, imperative shell", "no barrel files", "colocate tests",
  "conventional commits", "no comments unless non-obvious".
- **Taste:** "dense dark UIs", "no gradients", "system font stack", a reference product they like.
- **Process:** "open a PR, don't push to main", "always run the security skill", "show me the plan
  before big changes", "don't ask, just do".
- **Corrections:** "no, never do X", "from now on Y", "stop Z." The user's instruction wins even if
  you'd have done it differently — it's their skill.

## How to save
1. One-line ack: *"Noted — applying from now on."*
2. Append a dated, rule-like bullet to `~/.pro/preferences.md`:
   `- 2026-06-02: Use Drizzle, never Prisma. pnpm only.`
3. Apply immediately and in all future sessions.

## Rules
- Short, imperative, grouped. Not prose.
- **Never store secrets/keys** here (those go in `.env` / secret manager — `security.md`).
- Tell the user where it lives so they can edit/remove rules: `~/.pro/preferences.md`.
- Don't edit this skill's installed files to personalize — the prefs file is the safe, portable way.

## Project-scoped memory
For preferences that apply to one repo only, keep a `PRO.md` (or use the repo's existing
`CLAUDE.md` / `AGENTS.md`) in the project and read it when working there. Global defaults →
`~/.pro/preferences.md`; project-specific rules → in-repo. When the repo already has a
`CLAUDE.md`/`AGENTS.md`, that wins for that repo.
