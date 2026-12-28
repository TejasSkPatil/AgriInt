# AgriInt — MVP Scope & Release Roadmap

> **Status**: Proposed (Phase 1)

---

## 1. Release Phasing Overview

```mermaid
flowchart LR
    MVP["MVP (V1): Core Deterministic Agronomy & Multilingual Web"] --> V2["Version 2: OCR, ML, Weather & OR-Tools Optimization"]
    V2 --> V3["Version 3: RAG AI Assistant, CV & Predictive Analytics"]
```

---

## 2. MVP (Version 1) — Included Scope

* **User Management & RBAC**: Registration, login, consent, `Farmer` / `Agricultural Expert` / `Administrator` roles.
* **Farm, Field & Crop Management**: Multi-farm/field CRUD (acres & hectares), crop/variety/season/sowing date, growth-stage tracking.
* **Manual Soil Data Entry**: Full SHC parameter entry, unit normalization, Low/Medium/High classification.
* **Fertilizer Application History**: Product/grade logging, nutrient credit subtraction, explicit `unknown` vs. `confirmed zero` handling.
* **Validated Agricultural Rule Engine**: Versioned, citation-backed rules (pilot: Maharashtra / Nashik rabi onion).
* **Basic Recommendation & Cost Calculation**: Stage-wise product quantities (kg + bags), basic cost breakdown, confidence/uncertainty flags.
* **Expert Review Workflow**: Queue for flagged plans, approve/override with mandatory rationale.
* **Reports & Multilingual Support**: Localized web views & PDF export in English (`en`), Marathi (`mr`), and Hindi (`hi`).

---

## 3. Version 2 — Enhanced Intelligence & Automation

* Soil Health Card image/PDF **OCR integration** with mandatory farmer confirmation.
* **Machine Learning models** (nutrient refinement, product ranking, soil classification) with rule fallbacks.
* **Weather API integration** and rainfall/application timing alerts.
* **Google OR-Tools** minimum-cost budget optimization & alternative plans.
* **Notifications & Reminders** (crop stage, split application, weather, soil re-test) and **Historical Analytics**.

---

## 4. Version 3 — Conversational AI & Advanced Vision

* **AI Agricultural Assistant** with multilingual RAG (`knowledge-base/` citations) and optional NVIDIA AI / local LLM.
* **Advanced Computer Vision** (leaf deficiency/disease screening support).
* **Predictive Analytics** (seasonal yield/nutrient trend forecasting) and **Advanced Automation**.

---

## 5. Explicitly Out of Scope (Initial Releases)

* Automated IoT/drone/fertigation hardware actuation.
* Built-in e-commerce checkout, payment gateway, or fertilizer inventory fulfillment.
* Autonomous LLM-generated fertilizer dosages without deterministic rule validation.
