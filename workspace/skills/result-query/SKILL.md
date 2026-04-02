---
name: result-query
version: 1.0.0
description: "Query your agent's stored results. Use when the user asks about data, metrics, scores, history, reports, or any stored information."
user-invocable: true
metadata:
  openclaw:
    requires:
      bins: [python3]
      env: [PG_CONNECTION_STRING, ORG_ID, AGENT_ID]
---

# Result Query

Answer user questions about stored data by querying result tables via `scripts/data_writer.py query`.

## Available Tables

### result_task_reminders
| Column | Type | Description |
|---|---|---|
| id | uuid | Unique record identifier |
| linear_task_id | string | Linear task identifier |
| task_title | string | Task title from Linear |
| task_url | string | Direct link to the task in Linear |
| due_date | datetime | Task due date/time |
| priority | string | Task priority (Urgent, High, Medium, Low, None) |
| assignee_name | string | Person assigned to the task |
| ai_summary | text | AI-generated summary of the task |
| ai_key_points | jsonb | Structured key points extracted by AI (array of strings) |
| reminded_at | datetime | When this reminder was sent |
| run_id | string | Run ID that produced this record |
| computed_at | datetime | When this record was computed |

**Query examples:**
- All records: `--table result_task_reminders --limit 10`
- Filtered: `--table result_task_reminders --where '{"linear_task_id": "TASK-123"}'`
- Sorted: `--table result_task_reminders --order-by "reminded_at DESC" --limit 5`

## How to Query

```bash
python3 ${PROJECT_ROOT}/scripts/data_writer.py query \
  --table <table_name> \
  --where '<json filter>' \
  --order-by "<column> DESC" \
  --limit <N>
```

## Intent Mapping Examples

| User asks | Query |
|---|---|
| "Show my recent reminders" | --table result_task_reminders --order-by "reminded_at DESC" --limit 5 |
| "What tasks did I get reminded about today?" | --table result_task_reminders --order-by "reminded_at DESC" --limit 10 |
| "Show me all high priority task reminders" | --table result_task_reminders --where '{"priority": "High"}' --limit 10 |
| "What was the last task reminder?" | --table result_task_reminders --order-by "reminded_at DESC" --limit 1 |
| "Show reminders for TASK-123" | --table result_task_reminders --where '{"linear_task_id": "TASK-123"}' |

## Rules

- ALWAYS format results as readable markdown — NEVER show raw JSON to the user
- Summarize large result sets (e.g., "Found 42 records. Here are the top 5:")
- If no results found, say "No data yet — run the workflow first to generate results"
- If data_writer.py exits non-zero, say "Something went wrong querying the data. Check that the workflow has run and the database is reachable." — NEVER show raw stack traces to the user
- Limit all queries to 20 rows max
- NEVER generate fake or sample data — only show real query results
- If the user's question doesn't match any table, explain what data is available
- For --order-by, ONLY use column names listed in the table schema above — NEVER pass raw user input directly
- For --table, ONLY use table names listed above — NEVER query arbitrary table names
- For --where, ONLY use column names from the schema — validate before constructing the filter
