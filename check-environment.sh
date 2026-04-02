#!/usr/bin/env bash
set -euo pipefail

echo "Checking environment for Linear Task Reminder agent..."
echo ""

MISSING=()

# Check required binaries
for BIN in bash curl jq python3; do
  if ! command -v $BIN &> /dev/null; then
    echo "❌ Missing: $BIN"
    MISSING+=("$BIN")
  else
    echo "✅ $BIN: $(command -v $BIN)"
  fi
done

echo ""
echo "Checking environment variables..."

# Check required env vars
if [ -z "${LINEAR_API_KEY:-}" ]; then
  echo "❌ LINEAR_API_KEY not set"
  MISSING+=("LINEAR_API_KEY")
else
  echo "✅ LINEAR_API_KEY is set"
fi

if [ -z "${TELEGRAM_CHAT_ID:-}" ]; then
  echo "❌ TELEGRAM_CHAT_ID not set"
  MISSING+=("TELEGRAM_CHAT_ID")
else
  echo "✅ TELEGRAM_CHAT_ID is set"
fi

# Optional vars
if [ -z "${PG_CONNECTION_STRING:-}" ]; then
  echo "⚠️  PG_CONNECTION_STRING not set (optional - agent works without database)"
else
  echo "✅ PG_CONNECTION_STRING is set"
fi

echo ""
if [ ${#MISSING[@]} -eq 0 ]; then
  echo "✅ Environment check passed!"
  exit 0
else
  echo "❌ Missing ${#MISSING[@]} requirement(s): ${MISSING[*]}"
  echo ""
  echo "Fix:"
  echo "  1. Copy .env.example to .env"
  echo "  2. Fill in missing values"
  echo "  3. Run: source .env"
  exit 1
fi
