VENV?=~/.venvs/molt

.PHONY: setup activate run test lint

setup:
	bash setup.sh

activate:
	@echo "Run: source $(VENV)/bin/activate"

run:
	./run-in-venv.sh python scrape_trending.py

test:
	./run-in-venv.sh pytest -q

lint:
	./run-in-venv.sh ruff . && ./run-in-venv.sh black --check .
