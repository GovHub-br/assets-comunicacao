#!/usr/bin/env bash
set -euo pipefail

OWNER="${1:-GovHub-br}"
REPO="${2:-}"
RULESET_NAME="${RULESET_NAME:-protect default branch}"

if [ -z "$REPO" ]; then
  echo "Uso: $0 <owner> <repo>"
  echo "Exemplo: $0 GovHub-br novo-repositorio"
  exit 1
fi

if ! command -v gh >/dev/null 2>&1; then
  echo "Erro: GitHub CLI (gh) nao encontrado."
  exit 1
fi

if ! command -v jq >/dev/null 2>&1; then
  echo "Erro: jq nao encontrado."
  exit 1
fi

if [ -z "${GH_TOKEN:-}" ] && [ -z "${GITHUB_TOKEN:-}" ]; then
  gh auth status >/dev/null
fi

payload="$(jq -nc --arg name "$RULESET_NAME" '{
  name: $name,
  target: "branch",
  enforcement: "active",
  conditions: {
    ref_name: {
      include: ["~DEFAULT_BRANCH"],
      exclude: []
    }
  },
  rules: [
    { type: "deletion" },
    { type: "non_fast_forward" },
    {
      type: "pull_request",
      parameters: {
        required_approving_review_count: 1,
        dismiss_stale_reviews_on_push: false,
        required_reviewers: [],
        require_code_owner_review: false,
        dismissal_restriction: {
          enabled: false,
          allowed_actors: []
        },
        require_last_push_approval: false,
        required_review_thread_resolution: false,
        require_extra_approval_for_unattributed_changes: true,
        allowed_merge_methods: ["merge", "squash", "rebase"]
      }
    }
  ]
}')"

existing_id="$(
  gh api \
    -H "Accept: application/vnd.github+json" \
    "/repos/$OWNER/$REPO/rulesets" \
    --jq ".[] | select(.name == \"$RULESET_NAME\" and .target == \"branch\") | .id" |
    head -n 1
)"

if [ -n "$existing_id" ]; then
  gh api \
    --method PUT \
    -H "Accept: application/vnd.github+json" \
    "/repos/$OWNER/$REPO/rulesets/$existing_id" \
    --input - <<<"$payload" >/dev/null
  echo "Ruleset atualizada: $OWNER/$REPO ($RULESET_NAME)"
else
  gh api \
    --method POST \
    -H "Accept: application/vnd.github+json" \
    "/repos/$OWNER/$REPO/rulesets" \
    --input - <<<"$payload" >/dev/null
  echo "Ruleset criada: $OWNER/$REPO ($RULESET_NAME)"
fi

echo "Confira em: https://github.com/$OWNER/$REPO/settings/rules"
