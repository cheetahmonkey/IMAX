#!/usr/bin/env bash
set -euo pipefail

project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${project_dir}"

"${project_dir}/.venv/bin/python" "${project_dir}/check_imax.py" --delay-seconds 1

if [[ "${1:-}" == "--publish" ]]; then
  git add -- docs/index.html docs/*.html output/*_availability.csv output/*_available.md output/*_all.md current_feature.json
  if ! git diff --cached --quiet; then
    git commit -m "Refresh IMAX availability $(date '+%Y-%m-%d %H:%M %Z')"
  fi
  # A previous attempt may have committed successfully but failed to push.
  git push origin main
fi
