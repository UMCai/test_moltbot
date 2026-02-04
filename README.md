# test_moltbot

Bootstrap for a small coding-agent-friendly Python project.

Quickstart

1. Bootstrap the environment:

   - Create a per-user venv (recommended):
     ```bash
     bash setup.sh
     source ~/.venvs/molt/bin/activate
     ```

   - Or create an in-repo venv (useful for CI/testing):
     ```bash
     bash setup.sh --repo
     source .venv/bin/activate
     ```

2. Run the scraper (example):

   ```bash
   python scrape_trending.py
   ```

Development

- Dev dependencies are listed in requirements-dev.txt (pytest, black, ruff). Use the venv before running tests.
- CI: .github/workflows/test.yml will run tests and linters on push/PR.

Venv policy

- Default venv location: ~/.venvs/molt
- CI should recreate environment from requirements.txt
