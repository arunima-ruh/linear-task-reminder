#!/usr/bin/env bash
set -euo pipefail

# ── Environment Checks ────────────────────────────────────────────────────────
: "${LINEAR_API_KEY:?ERROR: LINEAR_API_KEY not set}"
: "${RUN_ID:?ERROR: RUN_ID not set}"
: "${PROJECT_ROOT:?ERROR: PROJECT_ROOT not set}"

# ── File Paths ────────────────────────────────────────────────────────────────
OUTPUT_FILE="/tmp/linear-task-fetcher_${RUN_ID}.json"

# ── Script Logic ──────────────────────────────────────────────────────────────
echo "Fetching tasks from Linear API..." >&2

# Linear GraphQL query to fetch all tasks with due dates
QUERY='query {
  issues(filter: { dueDate: { null: false } }) {
    nodes {
      id
      title
      url
      dueDate
      priority
      assignee { name }
      description
    }
  }
}'

# Call Linear API
RESPONSE=$(curl -s -X POST \
  -H "Authorization: ${LINEAR_API_KEY}" \
  -H "Content-Type: application/json" \
  --data "{\"query\":\"$(echo "$QUERY" | tr '\n' ' ')\"}" \
  https://api.linear.app/graphql)

# Check for errors
if echo "$RESPONSE" | jq -e '.errors' > /dev/null 2>&1; then
  echo "ERROR: Linear API returned errors:" >&2
  echo "$RESPONSE" | jq '.errors' >&2
  exit 1
fi

# Extract tasks and sort by due date, limit to 3
echo "$RESPONSE" | jq -c '[
  .data.issues.nodes[] | {
    id: .id,
    title: .title,
    url: .url,
    due_date: .dueDate,
    priority: (if .priority == 0 then "None" elif .priority == 1 then "Urgent" elif .priority == 2 then "High" elif .priority == 3 then "Medium" else "Low" end),
    assignee_name: (.assignee.name // "Unassigned"),
    description: .description
  }
] | sort_by(.due_date) | .[0:3]' > "${OUTPUT_FILE}"

# ── Output Validation ─────────────────────────────────────────────────────────
[ -s "${OUTPUT_FILE}" ] || { echo "ERROR: Output file empty" >&2; exit 1; }

TASK_COUNT=$(jq 'length' "${OUTPUT_FILE}")
echo "Fetched ${TASK_COUNT} task(s) with closest due dates" >&2
