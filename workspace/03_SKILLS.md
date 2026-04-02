# 03 — Skills

## Skills Registry

| Skill ID | Name | Mode | Risk | Description |
|----------|------|------|------|-------------|
| data-writer | Data Writer | Auto | Low | Handles database operations (provision, write, query) |
| result-query | Result Query | Auto | Low | User-invocable skill for querying reminder history |
| linear-task-fetcher | Linear Task Fetcher | Auto | Low | Fetches tasks from Linear API, filters by due date |
| task-analyzer | AI Task Analyzer | Auto | Low | Generates AI summaries and key points |
| telegram-sender | Telegram Sender | Auto | Low | Sends formatted reminders via native message tool |

## Execution Modes

- **Auto (5):** All skills run automatically in sequence
- **HiTL (0):** No human-in-the-loop approval required

## Dependencies

```
data-writer (always first)
    ↓
linear-task-fetcher (depends on: data-writer)
    ↓
task-analyzer (depends on: linear-task-fetcher)
    ↓
telegram-sender (depends on: task-analyzer)
```

## Dependency Order

1. data-writer
2. linear-task-fetcher
3. task-analyzer
4. telegram-sender
