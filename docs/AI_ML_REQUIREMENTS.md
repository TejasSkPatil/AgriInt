# AgriInt — AI and Machine Learning Requirements

> **Status**: Proposed (Phase 1) | **Core Principle**: The agricultural recommendation system **must remain 100% operational without any LLM dependency**. No models are trained or implemented in Phase 1.

---

## 1. Role Separation Across Intelligence Layers

| Layer | Responsibility | Release |
|---|---|---|
| **Rule-Based System** | Deterministic agronomic thresholds, STCR/nutrient balance, safety caps, split schedules | **MVP** |
| **Mathematical Optimization** | Minimum-cost fertilizer product selection under nutrient & budget constraints | **MVP (Basic) / V2 (OR-Tools)** |
| **OCR & Computer Vision** | Extract text/tables from Soil Health Card photos/PDFs; future leaf/crop diagnostics | **V2 (OCR) / V3 (CV)** |
| **Machine Learning** | Nutrient requirement refinement, product ranking, soil classification where validated | **V2** |
| **RAG & LLMs** | Multilingual (`en`/`mr`/`hi`) explanation and cited Q&A grounded in `knowledge-base/` | **V3** |

---

## 2. Candidate Technology Evaluation

| Capability | Candidate Technologies | Assessment Notes |
|---|---|---|
| **Tabular ML** | Scikit-learn, Random Forest, XGBoost, LightGBM | Strong baselines for small-to-medium structured agri datasets; interpretable via feature importance/SHAP |
| **Deep Learning / CV** | PyTorch, OpenCV | Optional GPU training on Google Colab (`ml/pyproject.toml` `[gpu]` extra) |
| **OCR** | PaddleOCR, Tesseract OCR | PaddleOCR strong on structured tables/multilingual; Tesseract lightweight fallback |
| **Optimization** | Google OR-Tools (LP/MILP) | Ideal for exact minimum-cost bag combinations under NPK & budget constraints |
| **RAG & Vector Search** | Vector index (e.g., pgvector / FAISS) + embeddings | Keeps retrieval local/auditable with source citations |
| **LLM Providers** | NVIDIA AI (optional API), local open-weights (Ollama) | Strictly behind `LLMProviderProtocol`; never computes dosages |

---

## 3. Proposed ML Model Specifications (Version 2+)

### Model 1: Nutrient Requirement Refinement
* **Problem Statement**: Refine macro/micronutrient targets using historical field, soil, weather, and yield outcomes.
* **Input Features**: Soil pH, EC, OC, N, P, K, crop, variety, district, irrigation, prior crop, seasonal rainfall.
* **Target Variable**: Optimal N, P₂O₅, K₂O (`kg/ha`) or yield response.
* **Candidate Algorithms**: XGBoost, LightGBM, Random Forest.
* **Evaluation Metrics**: RMSE, MAE, R², plus agronomic safety-bound violation rate (must be 0%).
* **Baseline & Fallback**: Deterministic ICAR/MPKV rule-engine output (`BR-008`).

### Model 2: Fertilizer Product Ranking
* **Problem Statement**: Rank suitable fertilizer combinations based on historical farmer adoption and effectiveness.
* **Input Features**: Net nutrient deficit, soil pH/EC, irrigation method (drip vs. flood), regional availability.
* **Target Variable**: Ranked product set / adoption score.
* **Candidate Algorithms**: LightGBM Ranker, Scikit-learn Logistic/Gradient Boosting.
* **Evaluation Metrics**: NDCG@k, Top-3 hit rate.
* **Baseline & Fallback**: Deterministic cost-ordered rule mapping.

### Model 3: Soil Fertility Classification
* **Problem Statement**: Classify soil fertility/salinity risk profiles when partial parameters are provided.
* **Input Features**: Soil test parameters, soil type, district.
* **Target Variable**: Fertility class (`Low` / `Medium` / `High` / `Saline`).
* **Candidate Algorithms**: Random Forest, Scikit-learn Gradient Boosting.
* **Evaluation Metrics**: Macro-F1, Recall on high-risk (saline/deficient) classes.
* **Baseline & Fallback**: Standard SHC threshold lookup table.

---

## 4. Safety & Governance Constraints

1. **Confidence & Out-of-Distribution Gate**: Every ML prediction returns a confidence score; below threshold, the system automatically falls back to the deterministic rule engine.
2. **Model Cards**: Every promoted model requires a model card in `ml/model_cards/` documenting training data, limitations, and bias checks.
3. **LLM Guardrails**: LLMs cannot generate or modify numeric fertilizer recommendations (`BR-015`).
