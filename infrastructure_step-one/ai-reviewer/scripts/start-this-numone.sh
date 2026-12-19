
#!/usr/bin/env bash

# AI Reviewer - WSL startup script

# Find project root automatically
PROJECT_ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

# AI Reviewer directory
AI_DIR="$PROJECT_ROOT/ai-reviewer"

echo "=================================="
echo " Starting AI Reviewer Environment"
echo "=================================="

# Check Python
if ! command -v python3 >/dev/null 2>&1; then
    echo "ERROR: Python3 is not installed."
    return 1
fi

# Navigate to AI Reviewer
cd "$AI_DIR" || return 1

echo "Project: $AI_DIR"

# Create virtual environment if missing
if [ ! -f ".venv/bin/activate" ]; then
    echo "Creating Python virtual environment..."
    python3 -m venv .venv || return 1
fi

# Activate virtual environment
source .venv/bin/activate || return 1

echo "=================================="
echo " AI Reviewer Environment Ready"
echo "=================================="

echo "Python: $(python --version)"
echo "Virtualenv: $VIRTUAL_ENV"
echo "Working directory: $(pwd)"

echo ""
echo "You are ready to work!"
