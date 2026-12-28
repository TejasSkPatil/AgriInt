.PHONY: help setup install dev backend frontend db-up db-down migrate lint format test build up down logs clean

help:
	@echo "AgriInt Development Commands:"
	@echo "  make setup     - Install pre-commit hooks and sync all environments"
	@echo "  make install   - Install backend, frontend, and ml dependencies"
	@echo "  make dev       - Start postgres and print local dev instructions"
	@echo "  make backend   - Run FastAPI locally with hot reload"
	@echo "  make frontend  - Run Next.js locally with hot reload"
	@echo "  make db-up     - Start PostgreSQL container"
	@echo "  make db-down   - Stop PostgreSQL container (preserves volume)"
	@echo "  make migrate   - Apply Alembic migrations"
	@echo "  make lint      - Run backend and frontend linters/typechecks"
	@echo "  make format    - Format backend and frontend code"
	@echo "  make test      - Run backend and frontend test suites"
	@echo "  make build     - Build Docker images and frontend production bundle"
	@echo "  make up        - Start full Docker Compose stack"
	@echo "  make down      - Stop Docker Compose stack (preserves database volume)"
	@echo "  make logs      - Tail Docker Compose logs"
	@echo "  make clean     - Remove build/cache artifacts (preserves database volume)"

setup: install
	pre-commit install

install:
	cd backend && uv sync --extra dev
	cd frontend && npm install
	cd ml && uv sync

dev: db-up
	@echo "PostgreSQL is up on localhost:5433."
	@echo "Run 'make backend' and 'make frontend' in separate terminals."

backend:
	cd backend && uv run uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload

frontend:
	cd frontend && npm run dev

db-up:
	docker compose up -d postgres

db-down:
	docker compose stop postgres

migrate:
	cd backend && uv run alembic upgrade head

lint:
	cd backend && uv run ruff check . && uv run mypy app
	cd frontend && npm run lint && npm run typecheck

format:
	cd backend && uv run ruff format .
	cd frontend && npm run format

test:
	cd backend && uv run pytest
	cd frontend && npm run test

build:
	cd frontend && npm run build
	docker compose build

up:
	docker compose up -d --build

down:
	docker compose down

logs:
	docker compose logs -f

clean:
	rm -rf frontend/.next backend/.pytest_cache backend/.ruff_cache backend/.mypy_cache
	find . -type d -name "__pycache__" -exec rm -rf {} +
