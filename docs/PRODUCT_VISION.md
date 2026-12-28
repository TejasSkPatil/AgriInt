# AgriInt — Product Vision & Objectives

> **Document Status**: Proposed (Phase 1 Planning) | **Pilot Region**: Maharashtra, India (Initial Case: Nashik Rabi Onion)

---

## 1. Product Vision Statement

Empower Indian farmers with **transparent, evidence-based, and affordable precision fertilizer and crop nutrition decisions** by uniting soil health diagnostics, validated agronomic science, historical fertilizer tracking, mathematical cost optimization, and multilingual AI assistance.

---

## 2. Core Agricultural Problems Addressed

| Problem ID | Problem | Impact on Farmers |
|---|---|---|
| **PROB-01** | Excessive fertilizer application | Soil degradation, micronutrient lockup, groundwater runoff, wasted capital |
| **PROB-02** | Incorrect fertilizer selection | Nutrient imbalance (e.g., over-applying Urea when P/K or S is limiting) |
| **PROB-03** | Unidentified nutrient deficiencies | Yield loss and poor crop quality (especially in high-value crops like onion) |
| **PROB-04** | Unnecessary agricultural expenditure | Reduced net farm profitability due to non-optimized input purchasing |
| **PROB-05** | Lack of personalized recommendations | Generic blanket dosages ignore field-level soil test values and prior applications |
| **PROB-06** | Difficulty interpreting Soil Health Cards (SHC) | Technical lab units (kg/ha, ppm, dS/m) are hard for farmers to translate into bag counts |
| **PROB-07** | Lack of historical fertilizer tracking | Residual nutrients from earlier applications are ignored, causing over-application |
| **PROB-08** | Language and accessibility barriers | English-only tools exclude regional farmers (Marathi, Hindi) |
| **PROB-09** | Limited access to agricultural expertise | Krishi Vigyan Kendra (KVK) / agronomist ratio cannot scale to every farm individually |
| **PROB-10** | Lack of evidence-based decision support | Decisions rely on word-of-mouth or input-dealer incentives rather than cited science |

---

## 3. Strategic Objectives

1. **OBJ-01 (Agronomic Safety & Accuracy)**: Deliver deterministic, rule-validated nutrient and fertilizer recommendations grounded in ICAR, state agricultural university (e.g., MPKV Rahuri), and Soil Health Card standards—never unverified LLM guesses.
2. **OBJ-02 (Cost Efficiency)**: Optimize fertilizer product combinations against farmer budgets and local market prices while meeting agronomic constraints.
3. **OBJ-03 (Longitudinal Intelligence)**: Track farm, field, crop cycle, soil test, and fertilizer application history so every recommendation accounts for prior nutrient inputs.
4. **OBJ-04 (Accessibility & Inclusion)**: Provide mobile-first, low-bandwidth-friendly interfaces in **English (`en`)**, **Marathi (`mr`)**, and **Hindi (`hi`)**.
5. **OBJ-05 (Human-in-the-Loop Governance)**: Enable Agricultural Experts / Agronomists to review, approve, and refine rules and edge-case recommendations.
6. **OBJ-06 (Progressive AI Augmentation)**: Introduce OCR, ML ranking/prediction, and RAG-grounded conversational assistance in phased releases without making the core recommendation engine dependent on LLMs.

---

## 4. Target Beneficiaries

```mermaid
flowchart LR
    V["AgriInt Platform"] --> F["Farmers (Primary Decision Makers)"]
    V --> E["Agronomists / KVK Experts (Rule & Quality Guardians)"]
    V --> A["Administrators (Catalog, Data & Governance)"]
    F --> O1["Lower Input Cost & Better Yield"]
    E --> O2["Scalable Advisory & Verified Rules"]
    A --> O3["Auditable, Safe Agricultural Data"]
```

---

## 5. Distinction Between Validated Requirements and Assumptions

* **Validated Requirements**: Core stack (Next.js, FastAPI, PostgreSQL 17, Docker, Python 3.12, `uv`), pilot focus on Maharashtra (Nashik rabi onion), mandatory separation of deterministic agronomy from LLMs, and multilingual support (`en`, `mr`, `hi`).
* **Assumptions (Pending Agronomist & Field Validation)**: Exact regional fertilizer price feeds, farmer adoption of Soil Health Card photo uploads vs. manual entry, and availability of labeled local yield datasets for Phase 2+ ML training.
