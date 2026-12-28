# Environment Variables

- **Root `.env`**: Shared Docker Compose & database variables (`POSTGRES_DB`, `POSTGRES_USER`, `POSTGRES_PASSWORD`, `POSTGRES_PORT`, `DATABASE_URL`, `DOCKER_DATABASE_URL`).
- **Backend `backend/.env`**: Optional overrides for FastAPI runtime settings (`SECRET_KEY`, `CORS_ORIGINS`, `LOG_LEVEL`).
- **Frontend `frontend/.env.local`**: Public Next.js settings (`NEXT_PUBLIC_API_BASE_URL`, `NEXT_PUBLIC_API_TIMEOUT_MS`, `NEXT_PUBLIC_DEFAULT_LOCALE`).
