#!/usr/bin/env bash
# Protege main: exige PR, 1 aprobación y los 5 checks del CI; sin push directo.
# Requiere gh autenticado con permisos de administrador. Uso: ./scripts/proteger-main.sh
set -euo pipefail

repo=$(gh repo view --json nameWithOwner --jq .nameWithOwner)

gh api -X PUT "repos/$repo/branches/main/protection" --input - > /dev/null <<'JSON'
{
  "required_status_checks": {
    "strict": true,
    "contexts": ["lint", "test", "audit", "docker-build", "trivy"]
  },
  "enforce_admins": true,
  "required_pull_request_reviews": {
    "required_approving_review_count": 1,
    "dismiss_stale_reviews": true,
    "require_last_push_approval": true
  },
  "restrictions": null,
  "allow_force_pushes": false,
  "allow_deletions": false
}
JSON

echo "main protegida en $repo"
