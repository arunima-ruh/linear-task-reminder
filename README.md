# 📋 Linear Task Reminder

On-demand Linear task reminder agent that finds closest due date tasks and sends AI-analyzed summaries to Telegram.

## Quick Start

```bash
# 1. Install dependencies
./install-dependencies.sh

# 2. Configure environment
cp .env.example .env
# Edit .env with your credentials

# 3. Verify setup
./check-environment.sh

# 4. Test the workflow
./test-workflow.sh
```

## What This Agent Does

- Fetches tasks from your Linear workspace
- Identifies the 3 tasks with the closest due dates
- Generates AI summaries and key points for each task
- Sends formatted reminders to your Telegram
- Stores reminder history in PostgreSQL (optional)

## Environment Variables

### Required

| Variable | Description | Where to get it |
|----------|-------------|----------------|
| `LINEAR_API_KEY` | Linear API key | https://linear.app/settings/api |
| `TELEGRAM_CHAT_ID` | Your Telegram chat ID | Message @userinfobot on Telegram |

### Optional (Database)

| Variable | Description | Default |
|----------|-------------|---------|
| `PG_CONNECTION_STRING` | PostgreSQL connection | (none - agent works without DB) |
| `ORG_ID` | Organization identifier | `default` |
| `AGENT_ID` | Agent identifier | `linear-task-reminder` |

## File Structure

```
linear-task-reminder/
├── README.md                          # This file
├── openclaw.json                      # Agent configuration
├── result-schema.yml                  # Database schema
├── requirements.txt                   # Python dependencies
├── .env.example                       # Environment template
├── env-manifest.yml                   # Structured env manifest
├── scripts/
│   └── data_writer.py                 # Database writer
├── workspace/
│   ├── SOUL.md                        # Agent personality
│   └── skills/                        # Skill definitions
├── skills/                            # Top-level skill copies
└── workflows/
    └── main.yaml                      # Workflow definition
```

## How It Works

1. **Fetch** — Calls Linear GraphQL API to get all tasks with due dates
2. **Filter** — Sorts by due date, keeps closest 3 tasks
3. **Analyze** — Generates AI summaries and extracts key points
4. **Notify** — Sends formatted message to Telegram
5. **Store** — Saves reminder history to PostgreSQL (if configured)

## Usage

### Run manually
```bash
# Trigger the workflow
openclaw run linear-task-reminder
```

### Query reminder history
Ask the agent:
- "Show my recent reminders"
- "What tasks did I get reminded about today?"
- "Show me all high priority task reminders"

## Support

For issues or questions:
- OpenClaw docs: https://docs.openclaw.ai
- Community: https://discord.com/invite/clawd
- ClawHub: https://clawhub.com
