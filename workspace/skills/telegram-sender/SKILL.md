---
name: telegram-sender
version: 1.0.0
description: "Sends formatted reminder with task details and AI analysis via native message tool"
user-invocable: false
metadata:
  openclaw:
    requires:
      env: [TELEGRAM_CHAT_ID]
    native_tool: message
---

# Telegram Sender

Sends task reminders to Telegram using the native `message()` tool.

## I/O Contract

**Input:** `/tmp/task-analyzer_${RUN_ID}.json`
**Output:** None (sends message)

## Instructions for Agent

This skill is handled by your native `message()` tool capability. When executing the workflow:

1. Read the analyzed tasks from `/tmp/task-analyzer_${RUN_ID}.json`
2. Format each task as a readable message with:
   - Task title and link
   - Due date (formatted as human-readable, e.g., "Tomorrow" or "Apr 5")
   - Priority level
   - Assignee
   - AI summary
   - Key points as bullet list
3. Call `message(action="send", channel="telegram", target=TELEGRAM_CHAT_ID, message=formatted_text)`

### Message Format Example:

```
🔔 Task Reminder

📋 **Task:** Implement user authentication
🔗 https://linear.app/workspace/issue/TASK-123
📅 **Due:** Tomorrow (Apr 3, 2026)
⚡ **Priority:** High
👤 **Assigned to:** John Doe

**Summary:**
Implement OAuth2 authentication flow for the web app. This includes setting up auth middleware and session management.

**Key Points:**
• Set up OAuth2 provider integration
• Implement session storage with Redis
• Add auth middleware to protected routes
• Write integration tests for auth flow

───────────────────────────────

[Repeat for each task up to 3]
```

### Rules

- Always send to `TELEGRAM_CHAT_ID` from environment
- Format due dates as human-readable (use relative time when within 7 days)
- Use emojis for visual clarity
- If 0 tasks, send: "No tasks with upcoming due dates found."
- If message fails, log error but DO NOT retry automatically
