# AgriInt — Feature Prioritization (MoSCoW)

> **Status**: Proposed (Phase 1)

---

## MoSCoW Matrix

| Priority | Feature / Capability | Target Release | Key Dependency |
|---|---|---|---|
| **Must Have** | User auth, RBAC (`Farmer`, `Expert`, `Admin`), Consent | MVP (V1) | PostgreSQL user/audit schema |
| **Must Have** | Farm & Field management (acres/hectares) | MVP (V1) | Auth |
| **Must Have** | Crop selection, sowing date, growth-stage tracking | MVP (V1) | Master Crop Catalog |
| **Must Have** | Manual Soil Health Card entry & unit normalization | MVP (V1) | Field management |
| **Must Have** | Fertilizer application history (`unknown` vs. `zero`) | MVP (V1) | Master Fertilizer Catalog |
| **Must Have** | Validated Agricultural Rule Engine (pilot: Nashik rabi onion) | MVP (V1) | Agronomist sign-off |
| **Must Have** | Deterministic nutrient balance & basic fertilizer plan | MVP (V1) | Rule Engine + History |
| **Must Have** | Basic fertilizer cost calculation | MVP (V1) | Regional Price Catalog |
| **Must Have** | Expert review, approval & override workflow | MVP (V1) | Recommendation Engine |
| **Must Have** | Multilingual UI & PDF report export (`en`, `mr`, `hi`) | MVP (V1) | Verified agri glossary |
| **Should Have** | Soil report image/PDF OCR + confirmation | Version 2 | Vision/OCR pipeline |
| **Should Have** | Google OR-Tools budget optimization | Version 2 | Price Catalog + Rules |
| **Should Have** | Weather API integration & timing alerts | Version 2 | External Weather Client |
| **Should Have** | Validated ML models (nutrient/ranking/soil) | Version 2 | Historical/yield datasets |
| **Should Have** | Reminders (application, stage, weather) & yield feedback | Version 2 | Background Workers |
| **Could Have** | Multilingual RAG AI Agricultural Assistant | Version 3 | Curated `knowledge-base/` |
| **Could Have** | Computer vision crop/leaf deficiency screening | Version 3 | Labeled CV datasets |
| **Could Have** | Predictive seasonal analytics | Version 3 | Multi-season yield data |
| **Won't Have** *(V1)* | Direct fertilizer e-commerce / payments / IoT hardware control | Post-V3 / Out of Scope | Third-party commerce/IoT |
