# AgriInt — Product Requirements Document (PRD)

> **Status**: Proposed Phase 1 Specification | **Pilot Scope**: Maharashtra, India (Nashik Rabi Onion)

---

## 1. Executive Summary

**AgriInt (Agri-Intellect)** is an AI/ML-powered Agricultural Intelligence and Precision Fertilizer Recommendation Platform. It translates field-level soil test data, crop growth stages, and prior fertilizer applications into **cost-optimized, stage-wise fertilizer plans** backed by validated agricultural rules and expert oversight.

---

## 2. Problem Statement & Agricultural Analysis

Indian smallholder and mid-scale farmers frequently apply fertilizers based on habit or dealer advice rather than soil test values. This causes:
* Over-application of Nitrogen (Urea) and under-application of Potassium, Phosphorus, or secondary/micronutrients (Sulphur, Zinc, Boron).
* Inability to convert Soil Health Card (SHC) lab metrics into actionable, stage-wise bag/kg quantities per acre or hectare.
* Blindness to residual nutrient contributions from earlier applications in the same season.

---

## 3. Product Vision & Objectives

See [PRODUCT_VISION.md](file:///Applications/Agents/AgriInt/docs/PRODUCT_VISION.md) (`OBJ-01` through `OBJ-06`).

---

## 4. Target Audience

1. **Farmers (Primary Users)**: Smallholder and progressive farmers in Maharashtra (initially Nashik rabi onion growers) needing clear, local-language fertilizer guidance.
2. **Agricultural Experts / Agronomists**: Domain specialists validating rule sets, reviewing flagged recommendations, and curating scientific references.
3. **Platform Administrators**: Operations staff managing crop catalogs, fertilizer composition/price tables, datasets, and system health.

---

## 5. Proposed Solution & Unique Value Proposition

| Dimension | Traditional Advisory | AgriInt Solution |
|---|---|---|
| **Basis** | Generic regional thumb rules | Field-specific soil report + validated rule engine + prior history |
| **Economics** | Ignores farmer budget | Minimum-cost fertilizer combination under nutrient constraints |
| **Timing** | One-time blanket advice | Crop-stage-wise split scheduling (basal, vegetative, bulb/fruit dev) |
| **Safety** | Unchecked AI chatbots can hallucinate | Deterministic agronomy core; LLMs restricted to explanation/RAG |
| **Language** | Mostly English | English, Marathi (`mr`), and Hindi (`hi`) |

---

## 6. Product Scope & Core Features

* **Core Features (MVP — Version 1)**: Auth & RBAC, Farm/Field management (acres & hectares), Crop & stage tracking, Manual soil test entry, Fertilizer application history, Validated agricultural rule engine, Nutrient balance & basic recommendation engine, Basic cost calculation, Expert review workflow, PDF/summary reports, Multilingual UI (`en`, `mr`, `hi`).
* **Version 2**: Soil report OCR (image/PDF), ML nutrient/yield ranking, Weather API integration & alerts, Google OR-Tools cost optimization, Historical analytics.
* **Version 3**: Multilingual RAG AI Agricultural Assistant (optional NVIDIA AI / local LLM), Advanced computer vision (deficiency detection), Predictive analytics.
* **Out of Scope (Phase 1 / MVP)**: Automated drone/tractor hardware control, direct e-commerce/payment checkout, unverified autonomous LLM dosage generation.

---

## 7. Business & User Requirements

* **BR-Core-1**: Every recommendation must be reproducible from stored inputs, rule version, and fertilizer catalog snapshot.
* **BR-Core-2**: Unknown fertilizer history must be modeled explicitly as *unknown*, never assumed to be zero.
* **BR-Core-3**: Unvalidated rules or unconfirmed OCR extractions must never be presented as approved agricultural advice.

---

## 8. Product Constraints & Dependencies

* **Technical**: Next.js (TypeScript), FastAPI (Python 3.12), PostgreSQL 17, Docker Compose, optional Colab GPU for ML training.
* **Domain**: Scientific formulas, STCR equations, and crop-stage thresholds must be validated by a qualified agronomist before production release.
* **External (V2/V3)**: Weather APIs, market price feeds, optional NVIDIA AI API.

---

## 9. Success Metrics & KPIs (Proposed Targets)

| Metric | Proposed Target (Post-MVP Pilot) | Measurement Method |
|---|---|---|
| **Recommendation Reproducibility** | 100% of plans traceable to rule version + inputs | Audit log inspection |
| **Cost Reduction vs. Farmer Baseline** | 10–20% reduction in excess N/P spend *(hypothesis)* | Pre/post season farmer feedback |
| **Expert Approval Turnaround** | < 24 hours for flagged recommendations *(target)* | Expert review timestamps |
| **API Availability** | ≥ 99.0% during cropping season *(target)* | Health check monitoring |
| **Language Coverage** | 100% MVP UI strings in `en`, `mr`, `hi` | i18n completeness check |

---

## 10. Assumptions and Risks

* **Assumptions**: Farmers have smartphone access (Android/mobile web) and can obtain or manually enter Soil Health Card values; agronomists are available to sign off on Nashik rabi onion rules before Phase 2/3 launch.
* **Key Risks**: Incorrect dosage rules, OCR misreads, missing application history, and low farmer trust. (Detailed in [RISK_ANALYSIS.md](file:///Applications/Agents/AgriInt/docs/RISK_ANALYSIS.md)).
