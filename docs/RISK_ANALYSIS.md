# AgriInt — Risk Analysis & Mitigation Matrix

> **Status**: Proposed (Phase 1)

---

## Risk Matrix

| Risk ID | Risk Description | Prob. | Impact | Severity | Mitigation Strategy | Responsible Role |
|---|---|---|---|---|---|---|
| **RSK-01** | Incorrect fertilizer recommendation causing crop burn or yield loss | Medium | Critical | **Critical** | Deterministic rules only; expert sign-off (`BR-010`); hard min/max safety caps; mandatory review on edge cases | Agricultural Expert |
| **RSK-02** | Inaccurate or outdated Soil Health Card lab report | High | High | **High** | Physical range validation; staleness warning (`BR-004`); confidence downgrade | Farmer / Expert |
| **RSK-03** | OCR extraction errors on uploaded soil reports *(V2)* | High | High | **High** | Mandatory farmer confirmation screen (`BR-002`); highlight low-confidence fields | Farmer / Engineering |
| **RSK-04** | Insufficient or biased training data for ML models *(V2)* | High | High | **High** | Keep core MVP 100% rule-based; strict OOD & confidence fallback to rules | ML Engineer / Expert |
| **RSK-05** | Regional agricultural differences not captured | Medium | High | **High** | Scope `agricultural-rules/` by state/district/agro-climatic zone; pilot Maharashtra first | Agricultural Expert |
| **RSK-06** | Unit conversion errors (`acre` vs `ha`, `ppm` vs `kg/ha`, bag weights) | Medium | Critical | **High** | Canonical internal units (`BR-003`); explicit unit fields; unit-tested conversion module | Backend Engineer |
| **RSK-07** | Missing farmer fertilizer history treated as zero | High | High | **High** | Explicit `unknown` vs `confirmed_zero` state (`BR-005`) with caution flag | Product / Backend |
| **RSK-08** | External API failures (Weather, NVIDIA AI, SMS) | Medium | Medium | **Medium** | Protocol abstraction + graceful degradation; core engine works offline from LLMs | Backend Engineer |
| **RSK-09** | AI/LLM hallucinations in conversational assistant *(V3)* | Medium | Critical | **High** | RAG grounding with citations; `BR-015` bans LLMs from setting numeric dosages | AI Engineer / Expert |
| **RSK-10** | Farmer data privacy breach or unauthorized access | Low | Critical | **High** | RBAC + owner isolation (`SEC-003`); encryption; consent tracking; secret protection | Security / Admin |
| **RSK-11** | Infrastructure / LLM API cost overruns | Medium | Medium | **Medium** | CPU-first local stack, Colab for GPU training, optional LLM behind rate limits | DevOps / Admin |
| **RSK-12** | Agricultural liability from advice misinterpretation | Medium | High | **High** | Clear advisory disclaimers, rule citations, and expert-approval status on all PDFs | Product / Legal / Expert |
| **RSK-13** | Low farmer adoption due to language or UI complexity | Medium | High | **High** | Mobile-first UI, `en`/`mr`/`hi` localization, simple bag-count outputs | Frontend / Product |
