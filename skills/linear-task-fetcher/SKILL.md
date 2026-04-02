---
name: linear-task-fetcher
version: 1.0.0
description: "Fetches all workspace tasks from Linear API, filters by due date, returns up to 3 closest deadline tasks"
user-invocable: false
metadata:
  openclaw:
    requires:
      bins: [bash, curl, jq]
      env: [LINEAR_API_KEY]
---

# Linear Task Fetcher

Fetches tasks from Linear API and returns the 3 tasks with the closest due dates.

## I/O Contract

**Input:** None (reads from Linear API)
**Output:** `/tmp/linear-task-fetcher_${RUN_ID}.json`

**Output format:**
```json
[
  {
    "id": "task-id",
    "title": "Task title",
    "url": "https://linear.app/...",
    "due_date": "2026-04-05T00:00:00Z",
    "priority": "High",
    "assignee_name": "John Doe",
    "description": "Full task description"
  }
]
```

## Execution

```bash
{baseDir}/scripts/run.sh
```
