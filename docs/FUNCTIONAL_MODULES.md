# AgriInt — Functional Module Requirements (Modules 01–16)

> **Status**: Proposed (Phase 1) | Priorities use MoSCoW (`Must`, `Should`, `Could`, `Won't` for MVP).

---

### MODULE 01 – Authentication and User Management
* **Purpose**: Secure onboarding, authentication, RBAC enforcement, and consent tracking.
* **Functional Requirements**: Registration, login/logout, profile editing, role assignment, password reset/recovery, explicit privacy consent recording (`FR-001`, `FR-002`, `SEC-001`–`SEC-004`).
* **Inputs**: Name, phone/email, password, preferred language (`en`/`mr`/`hi`), consent flags.
* **Processing**: Hash credentials, issue signed tokens, enforce RBAC, log auth events.
* **Outputs**: Auth tokens, user profile, consent audit record.
* **Dependencies**: PostgreSQL user & consent tables.
* **Business Rules**: Consent required before storing farm/soil data (`BR-014`).
* **Error Conditions**: Duplicate account, invalid credentials, expired/revoked token, missing consent.
* **Acceptance Criteria**: Unauthenticated requests to protected routes return `401`; cross-role/cross-owner access returns `403`.
* **Priority**: **Must Have (MVP)**

### MODULE 02 – Farm and Field Management
* **Purpose**: Model a farmer's physical land hierarchy (multiple farms, multiple fields).
* **Functional Requirements**: CRUD for farms and fields, location (state/district/taluka/village), area with acre/hectare toggle, soil type, irrigation source, field history (`FR-003`).
* **Inputs**: Farm name, location, field name, area + unit (`acre` | `hectare`), soil type, irrigation type.
* **Processing**: Convert and store canonical area in hectares (`1 ha = 2.47105 acres`) while retaining user display unit.
* **Outputs**: Farm/field records with normalized area.
* **Dependencies**: Module 01.
* **Business Rules**: Area must be > 0; unit must be explicit (`BR-003`).
* **Error Conditions**: Zero/negative area, invalid unit, missing location.
* **Acceptance Criteria**: Creating a field in acres displays accurately in both acres and hectares.
* **Priority**: **Must Have (MVP)**

### MODULE 03 – Crop Management
* **Purpose**: Track crop cycles, varieties, seasons, and growth stages per field.
* **Functional Requirements**: Select crop & variety, season (`Kharif`, `Rabi`, `Summer`, `Perennial`), sowing/transplanting date, current growth stage, previous crop, expected harvest (`FR-004`).
* **Inputs**: Field ID, crop ID, variety, season, sowing date, previous crop.
* **Processing**: Compute days after sowing/transplanting (DAS/DAT) and map to crop growth stage.
* **Outputs**: Active crop cycle and stage timeline.
* **Dependencies**: Module 02, Master Crop Catalog.
* **Business Rules**: Sowing date cannot be unrealistically far in the future; overlapping active cycles on the same field require confirmation.
* **Error Conditions**: Unsupported crop/variety, invalid date range.
* **Acceptance Criteria**: Crop stage updates deterministically from sowing date and crop calendar.
* **Priority**: **Must Have (MVP)**

### MODULE 04 – Soil Health Analysis
* **Purpose**: Capture and interpret field soil test data.
* **Functional Requirements**: Manual entry (`MVP`), image/PDF upload & OCR extraction (`V2`), mandatory user confirmation of OCR values, analysis of pH, EC, OC, N, P, K, micronutrients, and historical comparison (`FR-005`, `FR-006`).
* **Inputs**: Lab report image/PDF or manual values + units, lab test date.
* **Processing**: Unit normalization, range validation, status classification (Low/Medium/High per validated thresholds), OCR confidence flagging.
* **Outputs**: Confirmed soil profile, nutrient status summary, staleness warning if outdated.
* **Dependencies**: Module 02, Vision/OCR (`V2`).
* **Business Rules**: OCR values cannot be used until farmer confirms (`BR-002`); stale reports flagged (`BR-004`).
* **Error Conditions**: Out-of-range physical values (e.g., pH < 0 or > 14), unreadable image, unconfirmed OCR.
* **Acceptance Criteria**: Manual soil entry saves normalized values and flags low/medium/high status.
* **Priority**: **Must Have (Manual, MVP)** / **Should Have (OCR, V2)**

### MODULE 05 – Fertilizer Application History
* **Purpose**: Track prior fertilizer applications to avoid double-counting or over-application.
* **Functional Requirements**: Log fertilizer product/grade, quantity, date, method (basal, top-dressing, fertigation, foliar), treated area, and compute nutrient contribution (`FR-007`, `FR-008`).
* **Inputs**: Crop cycle ID, fertilizer ID/grade, quantity, unit, date, method, treated area.
* **Processing**: Convert product weight × NPK% into elemental/oxide nutrient equivalents; prevent duplicate entries; track remaining need.
* **Outputs**: Cumulative applied N, P₂O₅, K₂O, and micronutrients.
* **Dependencies**: Module 03, Master Fertilizer Catalog.
* **Business Rules**: Unknown history ≠ zero application (`BR-004`); duplicate same-day/same-product entries warned (`BR-005`).
* **Error Conditions**: Negative quantity, treated area > field area, future application date.
* **Acceptance Criteria**: Logging 50 kg Urea accurately credits 23 kg N to the active crop cycle.
* **Priority**: **Must Have (MVP)**

### MODULE 06 – Agricultural Rule Engine
* **Purpose**: Externalize, version, and evaluate scientific agricultural rules safely.
* **Functional Requirements**: Crop-, region-, soil-, and stage-specific rules, scientific citations, rule versioning, expert approval workflow, safety caps (`FR-009`, `FR-010`).
* **Inputs**: Normalized soil profile, crop, variety, region, growth stage, irrigation type.
* **Processing**: Match active `approved` rules for region/crop/stage; enforce min/max safety bounds.
* **Outputs**: Target nutrient requirements, split ratios, safety constraints, rule version ID & citations.
* **Dependencies**: Expert sign-off, `agricultural-rules/` repository.
* **Business Rules**: Only `approved` rules execute in production (`BR-010`).
* **Error Conditions**: No approved rule found for crop/region (falls back to safe refusal + expert escalation).
* **Acceptance Criteria**: Every rule execution logs its exact rule ID, version, and reference.
* **Priority**: **Must Have (MVP)**

### MODULE 07 – Fertilizer Recommendation Engine
* **Purpose**: Convert nutrient deficits into actionable, stage-wise fertilizer plans.
* **Functional Requirements**: Estimate nutrient requirement, identify deficiencies, subtract prior applications, select fertilizers, calculate quantities, plan splits, explain rationale, report confidence/uncertainty (`FR-011`, `FR-012`).
* **Inputs**: Rule engine output, confirmed soil profile, fertilizer history, field area.
* **Processing**: Nutrient balance calculation + product mapping + safety validation.
* **Outputs**: Stage-wise product quantities (kg and standard bags), explanation, confidence level, review flag.
* **Dependencies**: Modules 03, 04, 05, 06.
* **Business Rules**: Deterministic & reproducible (`BR-006`, `BR-012`); LLMs cannot alter quantities (`BR-015`).
* **Error Conditions**: Missing soil report, unconfirmed OCR, missing approved rules.
* **Acceptance Criteria**: Identical inputs + rule version always produce identical recommendations.
* **Priority**: **Must Have (MVP)**

### MODULE 08 – Budget and Cost Optimization
* **Purpose**: Help farmers meet nutrient needs at minimum cost or within a budget cap.
* **Functional Requirements**: Budget input, regional fertilizer market prices, cost calculation (`MVP`), LP/MILP minimum-cost optimization & alternative plans (`V2`) (`FR-013`).
* **Inputs**: Nutrient targets, available fertilizers & prices, optional max budget.
* **Processing**: Sum product costs (`MVP`); solve constrained optimization via OR-Tools (`V2`) without violating agronomic safety.
* **Outputs**: Cost breakdown, primary plan, and budget-constrained alternatives (with explicit nutrient trade-off warnings if budget is insufficient).
* **Dependencies**: Module 07, Price Catalog.
* **Business Rules**: Cost optimization must never violate minimum safety or crop-toxicity limits (`BR-007`).
* **Error Conditions**: Budget too low to meet minimum viable nutrition (warn user clearly).
* **Acceptance Criteria**: Cost totals match unit prices × recommended bags.
* **Priority**: **Must Have (Basic Cost, MVP)** / **Should Have (OR-Tools, V2)**

### MODULE 09 – Weather and Environmental Intelligence
* **Purpose**: Adjust application timing and alerts using local weather forecasts.
* **Functional Requirements**: Weather API integration, rainfall/temperature/humidity display, heavy-rain leaching alerts, spraying/top-dressing timing advice (`FR-014`).
* **Inputs**: Farm coordinates/district, forecast API data.
* **Processing**: Evaluate rain/wind thresholds against scheduled application dates.
* **Outputs**: Weather summary and actionable delay/proceed alerts.
* **Dependencies**: Module 02, External Weather Client.
* **Business Rules**: Weather API failure must degrade gracefully without blocking core recommendations.
* **Error Conditions**: API timeout, missing coordinates.
* **Acceptance Criteria**: Heavy rainfall forecast (> threshold) triggers a top-dressing delay warning.
* **Priority**: **Should Have (V2)**

### MODULE 10 – AI Agricultural Assistant
* **Purpose**: Provide conversational, multilingual, RAG-grounded guidance.
* **Functional Requirements**: Q&A on soil health and crop care, RAG retrieval with citations, context-aware answers, `en`/`mr`/`hi` support, optional NVIDIA AI or local LLM provider (`FR-015`).
* **Inputs**: User query, language, optional active farm/recommendation context.
* **Processing**: Retrieve verified documents from `knowledge-base/`, apply guardrails, generate cited response.
* **Outputs**: Multilingual explanation + source citations.
* **Dependencies**: RAG pipeline, Knowledge Base, LLM provider.
* **Business Rules**: Must not prescribe unvalidated fertilizer dosages (`BR-015`).
* **Error Conditions**: LLM unavailable (graceful message), out-of-scope query (refusal + KVK referral).
* **Acceptance Criteria**: Responses include citations and never contradict the deterministic plan.
* **Priority**: **Could Have (V3)**

### MODULE 11 – Machine Learning
* **Purpose**: Augment rule-based estimates with data-driven predictions and ranking where validated.
* **Functional Requirements**: Nutrient requirement prediction, fertilizer ranking, soil classification, confidence scoring, model versioning, feedback loop (`ML-001`–`ML-004`).
* **Inputs**: Historical soil, crop, weather, application, and yield features.
* **Processing**: Feature engineering, inference, confidence estimation, fallback to rules on low confidence.
* **Outputs**: Predicted values/rankings + confidence score.
* **Dependencies**: `ml/` pipelines, validated datasets.
* **Business Rules**: Never deploy unvalidated models; always retain rule-based fallback.
* **Error Conditions**: Missing features, low confidence, model artifact load failure.
* **Acceptance Criteria**: Inference degrades seamlessly to rule baseline if model is unavailable.
* **Priority**: **Should Have (V2)**

### MODULE 12 – Reports and Analytics
* **Purpose**: Deliver clear, printable, and visual summaries for farmers and experts.
* **Functional Requirements**: Soil health dashboard, recommendation reports, cost analysis, application history, PDF export, nutrient charts, historical comparison (`FR-016`).
* **Inputs**: Soil records, recommendations, application logs, cost data.
* **Processing**: Aggregate metrics, render charts and localized PDF templates.
* **Outputs**: Web dashboards and downloadable localized PDFs.
* **Dependencies**: Modules 04, 05, 07, 08, 16.
* **Business Rules**: Exported PDFs must display rule version, date, and disclaimer/approval status.
* **Error Conditions**: Empty history, PDF rendering failure.
* **Acceptance Criteria**: Farmer can download a readable localized PDF of an approved plan.
* **Priority**: **Must Have (MVP)**

### MODULE 13 – Notifications and Reminders
* **Purpose**: Keep farmers informed at critical crop stages and weather events.
* **Functional Requirements**: Stage-wise application reminders, crop-stage alerts, weather warnings, soil re-testing reminders (`FR-017`).
* **Inputs**: Crop schedule, weather alerts, notification preferences.
* **Processing**: Scheduled worker checks due events and dispatches in-app/SMS/WhatsApp notifications.
* **Outputs**: Localized notifications.
* **Dependencies**: Modules 03, 07, 09, Background Workers.
* **Business Rules**: Respect user notification opt-in/consent.
* **Error Conditions**: Gateway delivery failure (retry with backoff).
* **Acceptance Criteria**: Reminder fires within configured window before scheduled split application.
* **Priority**: **Should Have (V2)**

### MODULE 14 – Administration
* **Purpose**: Govern master data, users, rules, datasets, and platform health.
* **Functional Requirements**: User/role management, crop & fertilizer catalog CRUD, rule lifecycle management, dataset registry, system monitoring, audit logs (`FR-020`).
* **Inputs**: Admin actions, catalog updates.
* **Processing**: Validate changes, record immutable audit logs.
* **Outputs**: Updated catalogs, audit reports, health metrics.
* **Dependencies**: All core tables.
* **Business Rules**: All admin mutations must be audit-logged.
* **Error Conditions**: Deleting referenced master records (soft-delete/deprecate instead).
* **Acceptance Criteria**: Deactivating a fertilizer product prevents new recommendations from using it while preserving historical reports.
* **Priority**: **Must Have (MVP)**

### MODULE 15 – Expert Review and Feedback
* **Purpose**: Ensure agronomic safety via human review and close the loop with real harvest outcomes.
* **Functional Requirements**: Review queue, approve/reject/edit recommendations, farmer feedback, actual yield recording, effectiveness tracking (`FR-018`, `FR-019`).
* **Inputs**: Flagged recommendations, expert edits/comments, farmer yield & satisfaction data.
* **Processing**: Update recommendation status, store expert rationale, link yield outcomes to plan snapshots.
* **Outputs**: Approved/revised plan, effectiveness analytics.
* **Dependencies**: Modules 07, 12.
* **Business Rules**: Flagged/unvalidated plans cannot be marked `approved` without expert sign-off (`BR-010`).
* **Error Conditions**: Unauthorized review attempt, missing rejection reason.
* **Acceptance Criteria**: Expert override creates a new versioned recommendation preserving the original.
* **Priority**: **Must Have (MVP)**

### MODULE 16 – Multilingual Support
* **Purpose**: Ensure full accessibility across English, Marathi, and Hindi.
* **Functional Requirements**: Full UI translation (`en`, `mr`, `hi`), regional agricultural terminology glossary, localized units/numbers, mobile-first layout (`FR-021`).
* **Inputs**: User locale preference, localized JSON dictionaries, localized crop/fertilizer names.
* **Processing**: Resolve locale keys with safe fallback to English; render localized PDFs/notifications.
* **Outputs**: Localized UI and reports.
* **Dependencies**: All frontend modules & master catalogs.
* **Business Rules**: Domain terms (e.g., Urea, DAP, MOP, basal dose) must use expert-verified Marathi/Hindi terminology.
* **Error Conditions**: Missing translation key (fallback to `en` and log warning).
* **Acceptance Criteria**: Switching language updates all navigation, forms, and recommendation labels without reload errors.
* **Priority**: **Must Have (MVP)**
