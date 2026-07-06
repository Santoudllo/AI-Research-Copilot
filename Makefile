.PHONY: install sync update lint format test run clean

install:
	uv sync

sync:
	uv sync

update:
	uv lock --upgrade
	uv sync

lint:
	uv run ruff check .

format:
	uv run black .

test:
	uv run pytest

run:
	uv run uvicorn app.main:app --reload

clean:
	rm -rf .pytest_cache
	rm -rf .ruff_cache
	rm -rf .mypy_cache
	find . -type d -name "__pycache__" -exec rm -rf {} +
	find . -type f -name "*.pyc" -delete