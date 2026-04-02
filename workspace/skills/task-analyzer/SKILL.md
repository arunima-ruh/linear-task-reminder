---
name: task-analyzer
version: 1.0.0
description: "Reads task descriptions, generates AI summaries and key points for each task"
user-invocable: false
metadata:
  openclaw:
    requires:
      bins: [bash, jq, python3]
      env: [PG_CONNECTION_STRING, ORG_ID, AGENT_ID]
---

# AI Task Analyzer

Generates AI summaries and key points for each task from Linear.

## I/O Contract

**Input:** `/tmp/linear-task-fetcher_${RUN_ID}.json`
**Output:** `/tmp/task-analyzer_${RUN_ID}.json`

**Input format:**
```json
[
  {
    "id": "task-id",
    "title": "Task title",
    "description": "Full description"
  }
]
```

**Output format:**
```json
[
  {
    "linear_task_id": "task-id",
    "task_title": "Task title",
    "task_url": "https://...",
    "due_date": "2026-04-05T00:00:00Z",
    "priority": "High",
    "assignee_name": "John Doe",
    "ai_summary": "Concise AI-generated summary",
    "ai_key_points": ["Key point 1", "Key point 2", "Key point 3"],
    "reminded_at": "2026-04-02T12:00:00Z"
  }
]
```

## Execution

```bash
{baseDir}/scripts/run.sh
```
