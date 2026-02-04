#!/usr/bin/env bash
set -euo pipefail

# run-in-venv.sh: Run commands inside the project venv.
# Default venv: ~/.venvs/molt
# If .venv exists in repo, prefer that.

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
VENV_PATH="$HOME/.venvs/molt"
if [ -d "$REPO_DIR/.venv" ]; then
  VENV_PATH="$REPO_DIR/.venv"
fi

if [ ! -d "$VENV_PATH" ]; then
  echo "Venv not found at $VENV_PATH"
  echo "Create it by running: bash setup.sh (or setup.sh --repo to create .venv)"
  exit 1
fi

# Activate and run the passed command
# Usage: ./run-in-venv.sh python script.py
source "$VENV_PATH/bin/activate"
exec "$@"
