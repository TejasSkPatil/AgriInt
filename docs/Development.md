# Development Workflow

1. Create a feature branch: `git checkout -b feat/<topic>`.
2. Start PostgreSQL: `make db-up`.
3. Start backend & frontend: `make backend` and `make frontend`.
4. Run quality checks before committing: `make lint && make test`.
