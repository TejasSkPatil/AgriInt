# AgriInt — Requirements Traceability Matrix (RTM)

> **Status**: Proposed (Phase 1)

---

| Objective | Functional / AI Req | Non-Functional / Sec | User Story | Business Rule | Module | Acceptance Criteria Ref | Target Phase |
|---|---|---|---|---|---|---|---|
| **OBJ-01, OBJ-05** | `FR-001`, `FR-002` | `NFR-SEC01`, `NFR-SEC02`, `NFR-PRIV01` | `US-001`, `US-012` | `BR-014` | Module 01 (Auth) | `FR-001/002` RBAC & 401/403 checks | MVP (Phase 2+) |
| **OBJ-03** | `FR-003` | `NFR-U01` | `US-002` | `BR-001`, `BR-003` | Module 02 (Farm/Field) | Acre/ha canonical conversion | MVP (Phase 2+) |
| **OBJ-01, OBJ-03** | `FR-004` | `NFR-R01` | `US-003` | `BR-001` | Module 03 (Crop) | Deterministic DAS/DAT stage mapping | MVP (Phase 2+) |
| **OBJ-01, OBJ-03** | `FR-005`, `FR-006` | `NFR-P01`, `NFR-R01` | `US-004`, `US-005` | `BR-001`–`BR-004` | Module 04 (Soil) | Manual validation (`MVP`); OCR confirm (`V2`) | MVP / V2 |
| **OBJ-03** | `FR-007`, `FR-008` | `NFR-R01` | `US-006` | `BR-005`–`BR-007` | Module 05 (History) | `unknown` ≠ `zero`; nutrient credit math | MVP (Phase 2+) |
| **OBJ-01, OBJ-05** | `FR-009`, `FR-010` | `NFR-AI01`, `NFR-AI02` | `US-011` | `BR-008`, `BR-010` | Module 06 (Rules) | Approved rule version & citation logged | MVP (Phase 2+) |
| **OBJ-01, OBJ-02** | `FR-011`, `FR-012` | `NFR-P02`, `NFR-AI01`, `NFR-AI02` | `US-007` | `BR-008`–`BR-013`, `BR-015` | Module 07 (Recommend) | Reproducible stage-wise plan & snapshot | MVP (Phase 2+) |
| **OBJ-02** | `FR-013` | `NFR-P02` | `US-007` | `BR-009` | Module 08 (Cost/Opt) | Cost accuracy (`MVP`); OR-Tools (`V2`) | MVP / V2 |
| **OBJ-01** | `FR-014`, `FR-017` | `NFR-A01` | — | `BR-014` | Modules 09, 13 (Weather/Notify) | Graceful API fallback & rain alerts | V2 |
| **OBJ-04, OBJ-06** | `FR-015`, `ML-001`–`005` | `NFR-AI01`, `NFR-AI02` | — | `BR-015` | Modules 10, 11 (AI/ML) | Rule fallback; cited RAG; no LLM dosage | V2 / V3 |
| **OBJ-04, OBJ-05** | `FR-016`, `FR-018`, `FR-019`, `FR-020`, `FR-021` | `NFR-L01`, `NFR-U01`, `NFR-O01` | `US-008`–`US-012` | `BR-010`–`BR-014` | Modules 12, 14, 15, 16 | Localized PDF, expert queue, audit log | MVP / V2 |
