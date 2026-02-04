VENV?=~/.venvs/molt

.PHONY: setup activate run test lint

setup:
	bash setup.sh

activate:
	@echo "Run: source $(VENV)/bin/activate"

run:
	python scrape_trending.py

test:
	pytest -q

lint:
	ruff . && black --check .
