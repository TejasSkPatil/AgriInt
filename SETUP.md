# AgriInt Setup Guide

## Prerequisites (Intel macOS x86_64)
- Docker Desktop & Docker Compose
- Node.js 22+ & npm
- `uv` (`curl -LsSf https://astral.sh/uv/install.sh | sh`)
- `pre-commit` (`uv tool install pre-commit`)

## Quick Setup
1. Copy `.env.example` -> `.env`, `backend/.env.example` -> `backend/.env`, `frontend/.env.example` -> `frontend/.env.local`.
2. Fill in your existing PostgreSQL password for `agriint_user`.
3. Run `make setup`.
4. Run `make dev`, then `make backend` and `make frontend` in separate terminals.
