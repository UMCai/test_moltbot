#!/usr/bin/env bash
set -euo pipefail

# Bootstrap script: create venv and install dependencies
VENV_DIR="$HOME/.venvs/molt"
if [ "$1" = "--repo" ]; then
  VENV_DIR=".venv"
fi

echo "Creating venv at $VENV_DIR"
python3 -m venv "$VENV_DIR"
source "$VENV_DIR/bin/activate"
python -m pip install --upgrade pip
if [ -f requirements.txt ]; then
  pip install -r requirements.txt
fi
if [ -f requirements-dev.txt ]; then
  pip install -r requirements-dev.txt
fi

echo "Setup complete. Activate with: source $VENV_DIR/bin/activate" 
