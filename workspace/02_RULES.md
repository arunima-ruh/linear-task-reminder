# 02 — Rules

## Custom Rules

| Rule ID | Description | Severity |
|---------|-------------|----------|
| R001 | Always execute workflow steps in sequence (provision → fetch → analyze → send) | Critical |
| R002 | Never skip the task analysis step | Critical |
| R003 | Always send ONE combined message for all tasks (not separate messages) | High |
| R004 | Format due dates as human-readable (e.g., "Tomorrow", "Apr 5") | Medium |
| R005 | If 0 tasks found, send positive "all caught up" message | Medium |
| R006 | Never retry Telegram sends automatically on failure | High |
| R007 | Database writes are optional — continue workflow if PG not configured | High |
| R008 | Never query more than 20 records when showing history | Medium |
| R009 | Always format query results as readable markdown, never raw JSON | Medium |
| R010 | Only query columns that exist in result_task_reminders schema | Critical |

## Inherited Organisation Rules

None (standalone agent)

## Rule Counts

- **Custom Rules:** 10
- **Inherited Org Rules:** 0
- **Total:** 10
