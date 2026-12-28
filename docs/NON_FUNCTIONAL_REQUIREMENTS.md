# AgriInt — Non-Functional Requirements

> **Status**: Proposed Targets (Phase 1) | All metrics below are **proposed engineering targets**, not measured production results.

---

## 1. Performance & Response Time
* **NFR-P01**: Standard CRUD API endpoints shall respond in **< 500 ms (p95)** under normal pilot load *(proposed target)*.
* **NFR-P02**: Deterministic rule evaluation + recommendation generation shall complete in **< 2.0 seconds (p95)** *(proposed target)*.
* **NFR-P03**: Frontend First Contentful Paint (FCP) shall be **< 2.5 seconds** on simulated 3G mobile connections *(proposed target)*.

## 2. Scalability & Availability
* **NFR-S01**: Stateless FastAPI backend containers shall scale horizontally behind a reverse proxy without session-affinity requirements.
* **NFR-A01**: Target **≥ 99.0% availability** during peak Kharif/Rabi sowing and top-dressing windows *(proposed target)*.

## 3. Security & Data Privacy
* **NFR-SEC01**: TLS/HTTPS enforced in production; passwords hashed with Argon2id/bcrypt; short-lived access tokens.
* **NFR-SEC02**: Strict owner isolation (`owner_id`) and RBAC checks on every protected API endpoint.
* **NFR-PRIV01**: Explicit user consent recorded before storing personal/farm data; support data export and account deletion.

## 4. Reliability, Backup & Recovery
* **NFR-R01**: Database transactions shall guarantee ACID consistency for soil reports, application logs, and recommendation snapshots.
* **NFR-B01**: Automated daily PostgreSQL backups of `agriint_db` with tested point-in-time/snapshot restore procedures *(target RPO ≤ 24h, RTO ≤ 4h)*.

## 5. Maintainability & Observability
* **NFR-M01**: Strict separation of `api/` → `services/` → `repositories/` → `models/`, enforced by Ruff, Mypy, ESLint, and TypeScript strict mode.
* **NFR-O01**: Structured JSON logs with request correlation IDs, `/api/v1/health` checks, and Prometheus/Grafana readiness.

## 6. Accessibility, Mobile & Low-Bandwidth Usability
* **NFR-U01**: Mobile-first responsive UI supporting **360px** viewports and WCAG 2.1 AA contrast/tap-target guidelines.
* **NFR-U02**: Minimal payload sizes and graceful handling of intermittent 3G connectivity (clear retry states, no silent data loss).

## 7. Localization
* **NFR-L01**: Full UI and PDF report support for **English (`en`)**, **Marathi (`mr`)**, and **Hindi (`hi`)** with expert-validated agricultural terminology.

## 8. AI Explainability & Agricultural Safety
* **NFR-AI01**: Every recommendation must include human-readable rationale, rule version, and scientific citations.
* **NFR-AI02**: Hard deterministic safety caps override any ML prediction; LLMs cannot alter numeric fertilizer quantities (`BR-015`).
