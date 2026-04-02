# 05 — Access & Permissions

## Accessible Teams

- Engineering (default)

## Approval Permissions

None required (all skills run automatically)

## Model Configuration

- **Default Model:** openrouter/anthropic/claude-sonnet-4.5
- **Token Budget:** 1,000,000 tokens (standard)

## Permissions

- **Read:** Linear tasks via GraphQL API
- **Write:** PostgreSQL result_task_reminders table (if configured)
- **Send:** Telegram messages via native message tool

## Access Restrictions

- Cannot modify Linear tasks (read-only API access)
- Cannot access other agents' database schemas
- Cannot send to channels other than configured TELEGRAM_CHAT_ID
