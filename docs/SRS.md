# AgriInt — Software Requirements Specification (SRS)

> **Standard**: IEEE 830 / ISO/IEC/IEEE 29148 Style | **Status**: Proposed (Phase 1)

---

## 1. Introduction

### 1.1 Purpose
This SRS defines the functional, non-functional, data, AI/ML, security, and interface requirements for the **AgriInt** platform.

### 1.2 Scope
AgriInt covers farmer onboarding, farm/field/crop management, soil health intake (manual and OCR), fertilizer history tracking, deterministic rule-based and ML-assisted fertilizer recommendations, cost optimization, expert review, multilingual reporting, and RAG-based advisory.

### 1.3 Definitions & Acronyms
* **SHC**: Soil Health Card
* **STCR**: Soil Test Crop Response
* **NPK**: Nitrogen (N), Phosphorus (P / P₂O₅), Potassium (K / K₂O)
* **EC**: Electrical Conductivity (dS/m)
* **OC**: Organic Carbon (%)
* **RAG**: Retrieval-Augmented Generation
* **RBAC**: Role-Based Access Control

---

## 2. Overall System Description

### 2.1 Product Perspective
AgriInt is a modular monorepo web platform:
* **Frontend**: Next.js App Router (mobile-first responsive web).
* **Backend**: FastAPI REST API (`/api/v1`) with PostgreSQL 17 persistence.
* **ML Workspace**: Offline training/evaluation (`ml/`), with validated artifacts served by backend inference.

### 2.2 User Characteristics
* **Farmers**: Varying digital literacy; prefer Marathi/Hindi, mobile screens, and clear bag/kg units.
* **Agronomists**: Domain experts needing structured rule editors, scientific citation fields, and review queues.
* **Administrators**: Technical/operations staff managing master data, users, and audit logs.

### 2.3 Operating Environment
* Server: Linux containers via Docker Compose (`postgres:17`, FastAPI/Uvicorn, Next.js).
* Client: Modern mobile and desktop browsers (Chrome/Android, Safari/iOS) on 3G/4G networks.

---

## 3. Functional Requirements (`FR-*`)

| ID | Module | Requirement Description | Priority |
|---|---|---|---|
| **FR-001** | Auth | Users shall register, log in, and manage consent using secure credential/token authentication. | Must Have |
| **FR-002** | Auth | The system shall enforce RBAC for `Farmer`, `Agricultural Expert`, and `Administrator`. | Must Have |
| **FR-003** | Farm/Field | Farmers shall create and manage multiple farms and fields with area in acres or hectares. | Must Have |
| **FR-004** | Crop | Farmers shall record crop, variety, season, sowing date, and previous crop per field. | Must Have |
| **FR-005** | Soil | Farmers shall enter soil test parameters (pH, EC, OC, N, P, K, micronutrients) manually. | Must Have |
| **FR-006** | Soil/OCR | *(V2)* Users shall upload soil report images/PDFs for OCR extraction with mandatory user confirmation. | Should Have |
| **FR-007** | History | Farmers shall log prior fertilizer applications (grade, quantity, date, method, treated area). | Must Have |
| **FR-008** | History | The system shall distinguish `unknown` fertilizer history from `confirmed zero` application. | Must Have |
| **FR-009** | Rules | The rule engine shall evaluate crop-, region-, soil-, and stage-specific validated rules. | Must Have |
| **FR-010** | Rules | Every agricultural rule shall store version, scientific source reference, and expert approval status. | Must Have |
| **FR-011** | Recommend | The engine shall compute net nutrient requirements after adjusting for soil status and prior applications. | Must Have |
| **FR-012** | Recommend | The engine shall output stage-wise fertilizer products, quantities, explanations, and confidence/uncertainty. | Must Have |
| **FR-013** | Optimize | The system shall compute fertilizer cost and *(V2)* optimize combinations against a budget constraint. | Must/Should |
| **FR-014** | Weather | *(V2)* The system shall ingest weather forecasts and issue application timing alerts (e.g., heavy rain). | Should Have |
| **FR-015** | AI/RAG | *(V3)* The AI assistant shall answer farmer questions in `en`/`mr`/`hi` using cited RAG sources. | Could Have |
| **FR-016** | Reports | Users shall view and export (PDF) soil health summaries and fertilizer recommendation reports. | Must Have |
| **FR-017** | Notify | *(V2)* The system shall send crop-stage, application, weather, and soil-testing reminders. | Should Have |
| **FR-018** | Expert | Agronomists shall review, approve, reject, or override flagged recommendations with rationale. | Must Have |
| **FR-019** | Feedback | Farmers shall submit feedback and actual harvest yield against past recommendations. | Should Have |
| **FR-020** | Admin | Administrators shall manage crops, fertilizer catalogs, rule approvals, datasets, and audit logs. | Must Have |
| **FR-021** | i18n | The UI and reports shall support English (`en`), Marathi (`mr`), and Hindi (`hi`). | Must Have |

---

## 4. AI / ML Requirements (`ML-*`)

| ID | Requirement Description |
|---|---|
| **ML-001** | The core recommendation engine shall operate deterministically without requiring any LLM API. |
| **ML-002** | LLMs shall never independently invent or modify numeric fertilizer dosages. |
| **ML-003** | *(V2)* ML models (nutrient prediction, product ranking) shall report prediction confidence and fallback to rule baselines when confidence is low or inputs are out-of-distribution. |
| **ML-004** | *(V2)* All deployed ML models shall be versioned with model cards and reproducible training metadata. |
| **ML-005** | *(V3)* RAG responses shall attach source citations and refuse/flag queries outside the verified knowledge base. |

---

## 5. Data Requirements (`DATA-*`)

| ID | Requirement Description |
|---|---|
| **DATA-001** | All field areas and nutrient quantities shall normalize to canonical internal units (`ha`, `kg/ha`, `ppm`) while preserving display units (`acre`, `bag`). |
| **DATA-002** | Every generated recommendation shall snapshot its input soil report, fertilizer history, rule version, and fertilizer price version. |
| **DATA-003** | OCR-extracted soil values shall be stored with `confirmation_status = pending | confirmed | corrected` before use. |
| **DATA-004** | Soil reports older than the configured validity threshold shall trigger a staleness warning. |

---

## 6. Security & Privacy Requirements (`SEC-*`)

| ID | Requirement Description |
|---|---|
| **SEC-001** | Passwords shall be hashed with a strong adaptive algorithm (e.g., Argon2id/bcrypt); tokens shall expire and rotate. |
| **SEC-002** | All endpoints except `/health` and auth routes shall require authenticated RBAC authorization. |
| **SEC-003** | Farmers shall only access their own farms, fields, soil reports, and recommendations (strict tenant/owner isolation). |
| **SEC-004** | Personal data collection and AI/analytics usage shall require explicit user consent and support data export/deletion requests. |
| **SEC-005** | Secrets and API keys shall reside solely in environment variables and never be logged or committed. |

---

## 7. Non-Functional & Interface Requirements (`NFR-*`)

* **Performance (`NFR-001`)**: Standard API responses < 500 ms (p95); deterministic recommendation calculation < 2 s *(proposed targets)*.
* **Availability (`NFR-002`)**: ≥ 99.0% uptime during active Kharif/Rabi seasons *(proposed target)*.
* **Usability (`NFR-003`)**: Mobile-first UI usable on 360px viewports and low-bandwidth 3G connections.
* **External Interfaces**: REST/JSON over HTTPS (`/api/v1`), OpenAPI 3.1 contract, optional external Weather/Satellite/NVIDIA AI adapters behind protocol interfaces.
* **Acceptance Criteria**: Every `FR-*` must pass unit/integration tests, RBAC checks, and agronomist review (where domain-applicable) prior to release.
