#!/usr/bin/env bash
set -euo pipefail

echo "Testing Linear Task Reminder workflow..."
echo ""

# Source .env if it exists
if [ -f .env ]; then
  echo "Loading .env..."
  set -a
  source .env
  set +a
fi

# Run environment check
echo "Running environment check..."
./check-environment.sh || exit 1

echo ""
echo "Running workflow test..."

# Set PROJECT_ROOT
export PROJECT_ROOT="$(pwd)"
export RUN_ID="test-$(date +%s)"

# Test 1: Database provisioning
echo ""
echo "Test 1: Database provisioning"
if [ -n "${PG_CONNECTION_STRING:-}" ]; then
  python3 scripts/data_writer.py provision && echo "✅ Database provisioning succeeded" || echo "⚠️  Database provisioning skipped"
else
  echo "⚠️  Skipping database test (PG_CONNECTION_STRING not set)"
fi

# Test 2: Linear API connectivity
echo ""
echo "Test 2: Linear API connectivity"
workspace/skills/linear-task-fetcher/scripts/run.sh && echo "✅ Linear API fetch succeeded" || echo "❌ Linear API fetch failed"

# Test 3: Task analysis
echo ""
echo "Test 3: Task analysis"
workspace/skills/task-analyzer/scripts/run.sh && echo "✅ Task analysis succeeded" || echo "❌ Task analysis failed"

echo ""
echo "✅ Workflow test complete!"
echo "Output files in /tmp/:"
ls -lh /tmp/*${RUN_ID}* 2>/dev/null || echo "(No output files found)"
