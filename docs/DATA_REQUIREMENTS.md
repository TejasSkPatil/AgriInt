# AgriInt — Data and Dataset Requirements

> **Status**: Proposed (Phase 1) | No datasets are downloaded or assumed available without verification. External portals listed below are *candidate sources* pending licensing and schema inspection.

---

## 1. Core Operational & Analytical Data Categories

| Category | Purpose | Key Attributes (Types & Units) | Quality, Privacy & Update Rules |
|---|---|---|---|
| **Farmer Data** | Auth, locale, consent | `user_id` (UUID), `name` (str), `phone_or_email` (str), `locale` (`en`/`mr`/`hi`), `consent_ts` (datetime) | PII encrypted at rest; explicit consent required; user-initiated updates |
| **Farm Data** | Land grouping & location | `farm_id` (UUID), `owner_id` (UUID), `state`, `district`, `taluka`, `village` | Owner-isolated; validated against location master |
| **Field Data** | Physical plot unit | `field_id` (UUID), `farm_id` (UUID), `area_ha` (float, canonical), `display_unit` (`acre`/`ha`), `soil_type`, `irrigation_type` | `area_ha > 0`; updated when field boundaries/irrigation change |
| **Soil Test Data** | Nutrient baseline | `soil_report_id` (UUID), `test_date` (date), `ph` (float), `ec_dsm` (float), `oc_pct` (float), `n_kgha`, `p_kgha`, `k_kgha` (float), `s_ppm`, `zn_ppm`, `b_ppm` (float), `source` (`manual`/`ocr`), `confirmation_status` | Physical range checks; OCR requires confirmation; staleness flagged |
| **Crop Data** | Crop calendar & stages | `crop_id`, `variety`, `season` (`Kharif`/`Rabi`/`Summer`), `sowing_date` (date), `prev_crop`, `stage` | Master catalog admin-managed; cycle per season |
| **Fertilizer Composition** | Nutrient mapping | `product_id`, `name`, `n_pct`, `p2o5_pct`, `k2o_pct`, `s_pct`, `micronutrients` (JSON), `bag_weight_kg` (float) | FCO-verified; immutable versions for historical snapshots |
| **Fertilizer Price Data** | Cost calculation | `price_id`, `product_id`, `region`, `price_per_bag_inr` (decimal), `effective_date` (date) | Seasonal/monthly admin updates; missing region falls back to state avg |
| **Weather Data** *(V2)* | Timing & alerts | `district/coords`, `date`, `temp_min_c`, `temp_max_c`, `rainfall_mm`, `humidity_pct` | Cached API responses; graceful degradation on outage |
| **Agricultural Research** | Rule & RAG grounding | `doc_id`, `title`, `institution` (ICAR/MPKV/FAO), `crop`, `region`, `year`, `url_or_citation` | Expert-curated; no unverified web scraping |
| **Historical Application** | Residual nutrient credit | `app_id`, `cycle_id`, `product_id`, `qty_kg` (float), `applied_date` (date), `method`, `treated_area_ha` (float), `history_status` (`known`/`confirmed_zero`/`unknown`) | Prevent duplicate same-day entries; `unknown` kept distinct |
| **Yield Data** | Effectiveness tracking | `yield_id`, `cycle_id`, `actual_yield_qtl_per_ha` (float), `harvest_date` (date) | Self-reported by farmer; outlier-flagged before ML training |
| **Training & Validation Datasets** *(V2)* | ML model development | Feature matrix (soil, crop, weather, applied NPK) + target (yield / optimal nutrient) | Strict train/val/test split by season/region; zero data leakage |
| **Feedback Data** | Continuous improvement | `feedback_id`, `recommendation_id`, `rating` (1–5), `comments`, `expert_override_diff` | Linked to immutable recommendation snapshot |

---

## 2. Candidate External Data Sources (To Be Assessed in Phase 2+)

| Source | Potential Use | Assessment Needed |
|---|---|---|
| **AIKosh** | India-specific agri datasets & benchmarks | Verify dataset availability, license, and coverage for Maharashtra |
| **data.gov.in** | District crop, rainfall, and fertilizer statistics | Check API stability, update frequency, and open-government license |
| **ICAR / ICAR-DOGR / MPKV** | Authoritative crop nutrition & onion guidelines | Obtain formal publications/bulletins; requires agronomist review |
| **Soil Health Card (SHC) Portal** | Reference soil parameters & district baselines | Verify public aggregate data format and terms of use |
| **FAO** | Global soil/nutrient reference frameworks | Verify licensing (CC BY) and regional applicability |
| **Government Weather (IMD)** | Historical & forecast rainfall/temperature | Verify API access terms and spatial resolution |
| **Kaggle** | Public crop/soil benchmark datasets (prototyping only) | Never deploy models trained solely on synthetic/Kaggle data to farmers |

---

## 3. Missing Data & Governance Strategy

* **Missing Required Soil Core (`pH`, `N`, `P`, `K`)**: Block automated calculation or require explicit expert-approved regional baseline fallback with prominent uncertainty warning.
* **Missing Optional Micronutrients**: Mark as `not_tested` (never `0`) and advise soil testing where critical for the crop.
* **Missing Application History**: Mark as `unknown` (`BR-005`), lower confidence, and flag for caution.
* **Storage Layout**: Raw immutable files in `datasets/raw/`, schemas in `datasets/schemas/`, synthetic test fixtures in `datasets/synthetic/`.
