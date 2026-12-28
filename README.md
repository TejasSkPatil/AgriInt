# Agri-Intellect

AI-powered precision agronomy, soil health analysis, fertilizer optimization, and multilingual advisory platform.

## Architecture Overview

- `frontend/` — Next.js App Router web application (`en`, `mr`, `hi` locales)
- `backend/` — FastAPI service with layered architecture, agronomy engine, optimization, OCR/vision, AI agents, RAG, and background workers
- `ml/` — Model training, feature engineering, evaluation, and pipelines
- `datasets/` — Structured data lifecycle (`raw`, `interim`, `processed`, `schemas`, `synthetic`)
- `agricultural-rules/` — Region- and crop-specific agronomic rules (e.g., Maharashtra: onion, sugarcane, cotton, soybean, grapes)
- `knowledge-base/` — Curated agricultural literature and vector indexes
- `contracts/` — Shared OpenAPI, event, AI-output, and model interface contracts
- `infrastructure/` — Docker, Terraform, Nginx, Prometheus, and Grafana configurations

## Quick Start

1. Copy `.env.example` to `.env` and fill in your credentials.

   **Important:** Keep `.env` in `.gitignore` and never commit it. Share `.env.example` with placeholder values instead.

   If the AgriInt database already exists, changing `POSTGRES_PASSWORD` in `.env` won't reset the PostgreSQL user's password. Use the existing password or change it in PostgreSQL first, then update `.env` to match.

2. Start the stack:
   ```bash
   make up
   ```
