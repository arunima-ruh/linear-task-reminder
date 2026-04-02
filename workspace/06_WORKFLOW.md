# 06 — Workflow

## Workflow Diagram

```
┌─────────────────────┐
│  User Trigger       │ (Conversational: "check my tasks")
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│  provision-db       │ ← [Auto] Create schema if needed (optional)
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│  fetch-tasks        │ ← [Auto] Linear GraphQL API call
│  (linear-task-      │        Get all tasks with due dates
│   fetcher)          │        Sort by due date, keep 3 closest
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│  analyze-tasks      │ ← [Auto] Generate AI summaries
│  (task-analyzer)    │        Extract key points
│                     │        Write to database
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│  send-telegram      │ ← [Auto] Format message
│  (telegram-sender)  │        Send via message() tool
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│  Complete           │ (User receives Telegram notification)
└─────────────────────┘
```

## Phases

### Phase 1: Preparation
- provision-db: Ensure database schema exists (skip if no PG configured)

### Phase 2: Data Fetch
- fetch-tasks: Call Linear API, filter by due date, return top 3

### Phase 3: Processing
- analyze-tasks: Generate AI summaries, extract key points, write to DB

### Phase 4: Notification
- send-telegram: Format and send reminder via Telegram

## Exception Handling

| Error | Action |
|-------|--------|
| Linear API fails | Stop workflow, report error to user |
| No tasks found | Send "all caught up" message |
| Database write fails | Log warning, continue (DB is optional) |
| Telegram send fails | Report error, do not retry |
