# AgriInt Agent Instructions

## Project Overview
AgriInt is an AI/ML-based Agricultural Intelligence and Fertilizer Recommendation Platform.

## Repository Rules
- Never commit `.env`, `.env.local`, or database credentials.
- Preserve the existing PostgreSQL volume `agriint_postgres_data` (never run `docker compose down -v`).
- Keep `backend/` business logic in `services/` and DB queries in `repositories/`.
- Keep `ml/` GPU dependencies optional (`ml/pyproject.toml` `[gpu]` extra); heavy training runs on Google Colab.

## Validation Commands
- Backend lint/types: `cd backend && uv run ruff check . && uv run mypy app`
- Backend tests: `cd backend && uv run pytest`
- Frontend lint/types: `cd frontend && npm run lint && npm run typecheck`
