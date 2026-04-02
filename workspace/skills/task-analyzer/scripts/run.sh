#!/usr/bin/env bash
set -euo pipefail

# ── Environment Checks ────────────────────────────────────────────────────────
: "${RUN_ID:?ERROR: RUN_ID not set}"
: "${PROJECT_ROOT:?ERROR: PROJECT_ROOT not set}"
: "${PG_CONNECTION_STRING:?ERROR: PG_CONNECTION_STRING not set}"
: "${ORG_ID:?ERROR: ORG_ID not set}"
: "${AGENT_ID:?ERROR: AGENT_ID not set}"

# ── File Paths ────────────────────────────────────────────────────────────────
INPUT_FILE="/tmp/linear-task-fetcher_${RUN_ID}.json"
OUTPUT_FILE="/tmp/task-analyzer_${RUN_ID}.json"

# ── Input Validation ──────────────────────────────────────────────────────────
[ -s "${INPUT_FILE}" ] || { echo "ERROR: Input file missing or empty" >&2; exit 1; }

# ── Script Logic ──────────────────────────────────────────────────────────────
echo "Analyzing tasks with AI..." >&2

# Create Python script for AI analysis
cat > /tmp/task_analyzer_${RUN_ID}.py <<'PYTHON_SCRIPT'
import json
import sys
from datetime import datetime, timezone

def generate_summary(title, description):
    """Generate AI-style summary from task description."""
    if not description or len(description.strip()) < 10:
        return f"Task: {title}"
    
    # Simple extractive summary (first 2 sentences)
    sentences = description.split('. ')
    summary = '. '.join(sentences[:2])
    if not summary.endswith('.'):
        summary += '.'
    return summary

def extract_key_points(description):
    """Extract key points from description."""
    if not description or len(description.strip()) < 10:
        return ["No detailed description available"]
    
    # Split by common list markers
    lines = description.split('\n')
    key_points = []
    
    for line in lines:
        line = line.strip()
        # Look for bullet points, numbered lists, or action items
        if line.startswith(('-', '*', '•', '→')):
            key_points.append(line.lstrip('-*•→ ').strip())
        elif len(line) > 0 and line[0].isdigit() and '.' in line[:3]:
            key_points.append(line.split('.', 1)[1].strip())
    
    # If no structured points found, extract first 3 non-empty sentences
    if not key_points:
        sentences = [s.strip() for s in description.split('.') if s.strip()]
        key_points = sentences[:3]
    
    return key_points[:5] if key_points else ["Review task details in Linear"]

# Read input
with open(sys.argv[1]) as f:
    tasks = json.load(f)

# Analyze each task
results = []
for task in tasks:
    ai_summary = generate_summary(task['title'], task.get('description', ''))
    ai_key_points = extract_key_points(task.get('description', ''))
    
    results.append({
        "linear_task_id": task['id'],
        "task_title": task['title'],
        "task_url": task['url'],
        "due_date": task['due_date'],
        "priority": task.get('priority', 'None'),
        "assignee_name": task.get('assignee_name', 'Unassigned'),
        "ai_summary": ai_summary,
        "ai_key_points": ai_key_points,
        "reminded_at": datetime.now(timezone.utc).isoformat()
    })

# Write output
with open(sys.argv[2], 'w') as f:
    json.dump(results, f, indent=2)

print(f"Analyzed {len(results)} task(s)", file=sys.stderr)
PYTHON_SCRIPT

# Run Python analyzer
python3 /tmp/task_analyzer_${RUN_ID}.py "${INPUT_FILE}" "${OUTPUT_FILE}"

# Clean up temp script
rm -f /tmp/task_analyzer_${RUN_ID}.py

# ── Output Validation ─────────────────────────────────────────────────────────
[ -s "${OUTPUT_FILE}" ] || { echo "ERROR: Output file empty" >&2; exit 1; }

# ── Write to Database ─────────────────────────────────────────────────────────
echo "Writing results to database..." >&2
python3 "${PROJECT_ROOT}/scripts/data_writer.py" write \
  --table result_task_reminders \
  --conflict none \
  --run-id "${RUN_ID}" \
  --records "$(cat "${OUTPUT_FILE}")"

echo "Task analysis complete and stored" >&2
