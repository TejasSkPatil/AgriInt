# AgriInt — Business Rules

> **Status**: Proposed (Phase 1) | Every rule has a unique `BR-*` identifier for traceability.

---

## 1. Input Validation & Data Integrity Rules

| Rule ID | Category | Rule Statement |
|---|---|---|
| **BR-001** | Input Validation | Field area, fertilizer quantities, and non-negative lab measurements must be strictly > 0 where applicable; soil pH must lie within `[0.0, 14.0]`. |
| **BR-002** | OCR Confirmation | OCR-extracted soil report values must be stored with `status = pending_confirmation` and **cannot** be used in recommendation calculations until explicitly confirmed or corrected by the user. |
| **BR-003** | Unit Consistency | Every numeric input (area, soil nutrient, fertilizer weight) must carry an explicit unit; internal calculations normalize to canonical units (`ha`, `kg/ha`, `ppm`, `kg`). |
| **BR-004** | Soil Report Validity | Soil reports older than the configured validity period (e.g., > 24 months, *agronomist-configurable*) must trigger a staleness warning and lower recommendation confidence. |

---

## 2. Fertilizer History & Calculation Rules

| Rule ID | Category | Rule Statement |
|---|---|---|
| **BR-005** | Unknown vs. Zero History | **Unknown** fertilizer history must remain distinct from **confirmed zero** application. Unknown history must trigger a lower confidence score and an expert-review/caution flag. |
| **BR-006** | Duplicate Prevention | Logging the same fertilizer grade on the same field and date must trigger a duplicate-entry warning requiring explicit confirmation. |
| **BR-007** | Treated Area Bound | The treated area of a fertilizer application record cannot exceed the registered area of the target field. |
| **BR-008** | Reproducibility | Scientific and nutrient balance calculations must be 100% deterministic and reproducible from stored inputs, rule version, and catalog version. |
| **BR-009** | Safety & Budget Constraints | Budget optimization must never violate minimum agronomic safety floors or maximum toxicity/salinity caps. If budget is insufficient, the system must warn the farmer explicitly. |

---

## 3. Governance, Approval & AI Safety Rules

| Rule ID | Category | Rule Statement |
|---|---|---|
| **BR-010** | Rule Approval Gate | Only rules with `status = approved` and a valid scientific citation may execute in production recommendations. |
| **BR-011** | Recommendation Release | Unvalidated or flagged recommendations (e.g., extreme soil EC/pH, missing history, low ML confidence) must not be marked as `approved agricultural advice` until reviewed by an Agricultural Expert. |
| **BR-012** | Snapshot Retention | Every recommendation must permanently retain a snapshot of its input soil report, fertilizer history, rule version, and supporting citations. |
| **BR-013** | Recommendation Revision | Expert overrides or input corrections must generate a new recommendation version rather than overwriting historical records. |
| **BR-014** | Data Ownership & Consent | Farmers own their farm, field, and soil data; explicit user consent is required prior to processing, and data retention/deletion policies must be honored. |
| **BR-015** | LLM Safety Restriction | Large Language Models (LLMs) must **never** independently calculate, invent, or alter numeric fertilizer quantities; they may only explain validated outputs or retrieve cited knowledge-base content. |
