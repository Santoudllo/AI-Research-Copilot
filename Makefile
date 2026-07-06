.PHONY: install

install:
	uv sync

.PHONY: up

up:
	docker compose up -d

.PHONY: down

down:
	docker compose down

.PHONY: build

build:
	docker compose build

.PHONY: rebuild

rebuild:
	docker compose down
	docker compose up -d --build

.PHONY: logs

logs:
	docker compose logs -f

.PHONY: shell

shell:
	docker compose exec api bash

.PHONY: api

api:
	uv run uvicorn app.main:app --reload --host 0.0.0.0 --port 8000

.PHONY: lint

lint:
	uv run ruff check .

.PHONY: format

format:
	uv run black .

.PHONY: test

test:
	uv run pytest

.PHONY: health

health:
	bash scripts/health.sh

.PHONY: reset

reset:
	bash scripts/reset.sh