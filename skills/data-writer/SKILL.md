---
name: data-writer
version: 1.0.0
description: "Writes and queries agent results via scripts/data_writer.py."
user-invocable: false
metadata:
  openclaw:
    always: true
    requires:
      bins: [python3]
      env: [PG_CONNECTION_STRING, ORG_ID, AGENT_ID]
---

# Data Writer

## Provision (first run only)
```bash
python3 ${PROJECT_ROOT}/scripts/data_writer.py provision
```

## Write to result_task_reminders
```bash
python3 ${PROJECT_ROOT}/scripts/data_writer.py write \
  --table result_task_reminders \
  --conflict none \
  --run-id "${RUN_ID}" \
  --records '[{
    "linear_task_id": "TASK-123",
    "task_title": "Example task",
    "task_url": "https://linear.app/...",
    "due_date": "2026-04-05T00:00:00Z",
    "priority": "High",
    "assignee_name": "John Doe",
    "ai_summary": "Task summary here",
    "ai_key_points": ["point 1", "point 2"],
    "reminded_at": "2026-04-02T12:00:00Z"
  }]'
```

## Query result_task_reminders
```bash
python3 ${PROJECT_ROOT}/scripts/data_writer.py query \
  --table result_task_reminders \
  --limit 10 \
  --order-by "reminded_at DESC"
```
