#!/usr/bin/env bash
set -euo pipefail

if ! command -v gh >/dev/null 2>&1; then
  echo "gh CLI not found. Install from https://cli.github.com/" >&2
  exit 1
fi

if ! gh auth status >/dev/null 2>&1; then
  echo "gh CLI not authenticated. Run: gh auth login" >&2
  exit 1
fi

REPO_SLUG=${GITHUB_REPOSITORY:-}
if [[ -z "$REPO_SLUG" ]]; then
  REPO_SLUG=$(gh repo view --json nameWithOwner -q .nameWithOwner)
fi
OWNER=${REPO_SLUG%%/*}
REPO=${REPO_SLUG##*/}

apply_protection() {
  local branch=$1
  local json
  json=$(cat <<JSON
{
  "required_status_checks": {
    "strict": true,
    "checks": [
      {"context": "commitlint"},
      {"context": "dco"},
      {"context": "terraform"},
      {"context": "build"}
    ]
  },
  "enforce_admins": true,
  "required_pull_request_reviews": {
    "required_approving_review_count": ${2},
    "dismiss_stale_reviews": true,
    "require_code_owner_reviews": true
  },
  "restrictions": null,
  "allow_force_pushes": false,
  "allow_deletions": false,
  "required_conversation_resolution": true
}
JSON
)
  echo "Applying protection to ${branch} on ${OWNER}/${REPO}..."
  echo "$json" | gh api \
    --method PUT \
    -H "Accept: application/vnd.github+json" \
    "/repos/${OWNER}/${REPO}/branches/${branch}/protection" \
    --input - >/dev/null
  echo "Done."
}

apply_protection main 1
apply_protection prod 2 || true

echo "Note: For manual prod deploy approvals, configure the 'prod' Environment with required reviewers." >&2
