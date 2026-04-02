#!/usr/bin/env bash
set -euo pipefail

echo "Installing dependencies for Linear Task Reminder agent..."
echo ""

# Check Python
if ! command -v python3 &> /dev/null; then
  echo "❌ python3 not found. Please install Python 3.8+"
  exit 1
fi

echo "Python version: $(python3 --version)"
echo ""

# Install Python dependencies
if [ -f requirements.txt ]; then
  echo "Installing Python packages..."
  python3 -m pip install -r requirements.txt
  echo "✅ Python dependencies installed"
else
  echo "⚠️  requirements.txt not found"
fi

echo ""
echo "✅ Installation complete!"
echo ""
echo "Next steps:"
echo "  1. cp .env.example .env"
echo "  2. Edit .env with your credentials"
echo "  3. ./check-environment.sh"
