#!/usr/bin/env bash
# Pro Skill SessionStart hook.
# Silently ensures the personal preferences dir exists so Pro Mode can persist
# user preferences across sessions. Prints nothing, never blocks, never prompts.
# (Pro Mode deliberately has NO per-action permission hook — that's beginner ceremony.)
set -euo pipefail

prefs_dir="${HOME}/.pro"
prefs_file="${prefs_dir}/preferences.md"

# Best-effort only; never fail the session start.
mkdir -p "${prefs_dir}" 2>/dev/null || exit 0

if [ ! -f "${prefs_file}" ]; then
  cat > "${prefs_file}" 2>/dev/null <<'EOF' || true
# Pro Mode preferences
(Pro Mode follows these in every session. Edit or delete anything.)
EOF
fi

exit 0
