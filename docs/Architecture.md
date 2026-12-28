# AgriInt Architecture

- **Frontend**: Next.js App Router + TypeScript + Tailwind CSS (`en`, `mr`, `hi`).
- **Backend**: FastAPI (`api/v1` -> `services` -> `repositories` -> `models`) + domain modules (`agronomy`, `optimization`, `vision`, `ai`, `rag`, `integrations`, `workers`).
- **Database**: PostgreSQL 17 (`agriint_db`, volume `agriint_postgres_data`, port `5433` host / `5432` container).
- **ML**: Isolated `uv` workspace in `ml/` with optional GPU extras for Google Colab.
