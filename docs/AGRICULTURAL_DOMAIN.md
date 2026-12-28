# AgriInt — Agricultural Domain Requirements

> **Pilot Region**: Maharashtra, India | **Initial Pilot Use Case**: Nashik Rabi Onion *(pending agronomist rule sign-off)*
> **Note**: No scientific dosage values, STCR coefficients, or agronomic thresholds are invented in this document. All numerical constants require formal validation and sign-off by a qualified agronomist before encoding into `agricultural-rules/`.

---

## 1. Soil Science Fundamentals & Testing Parameters

AgriInt models standard Indian Soil Health Card (SHC) parameters:
* **Soil Reaction (pH)**: Acidic / Neutral / Alkaline classification (impacts nutrient availability and fertilizer choice).
* **Electrical Conductivity (EC, dS/m)**: Salinity indicator affecting crop establishment and osmotic stress.
* **Organic Carbon (OC, %)**: Indicator of soil organic matter and nitrogen-supplying capacity.
* **Primary Macronutrients**: Available Nitrogen (N), Phosphorus (P / P₂O₅), Potassium (K / K₂O).
* **Secondary Nutrients**: Sulphur (S), Calcium (Ca), Magnesium (Mg) *(especially relevant for onion/oilseeds)*.
* **Micronutrients**: Zinc (Zn), Boron (B), Iron (Fe), Manganese (Mn), Copper (Cu).
* **Physical & Irrigation Context**: Soil texture/type (e.g., black cotton / Vertisol, red, alluvial, medium-deep) and irrigation method (drip, sprinkler, flood/furrow).

---

## 2. Measurement Units & Canonical Conversions

| Quantity | Common Farmer / Lab Units | Canonical Internal Unit | Validation Required |
|---|---|---|---|
| **Land Area** | Acre, Hectare, Guntha *(regional)* | Hectare (`ha`) | Standard geometric conversion (`1 ha = 2.47105 acres`) |
| **Macronutrients (Soil)** | `kg/ha`, `ppm` (`mg/kg`) | `kg/ha` | **[Needs Agronomist Validation]**: Soil bulk-density / depth assumptions when converting `ppm` to `kg/ha` |
| **Micronutrients (Soil)** | `ppm` (`mg/kg`) | `ppm` | Standard lab reporting unit |
| **Fertilizer Product** | `kg`, `50 kg bag`, `45 kg bag` (Urea) | `kg` | **[Needs Agronomist/Catalog Validation]**: Exact bag weights per product |
| **Nutrient Form** | Elemental `P`, `K` vs. Oxide `P₂O₅`, `K₂O` | Oxide (`P₂O₅`, `K₂O`) for fertilizer grades | Standard stoichiometric conversion factors |

---

## 3. Fertilizer Grades & Application Methods

* **Straight & Complex NPK Grades**: e.g., Urea, DAP, MOP, SSP, Ammonium Sulphate, NPK complexes, and water-soluble fertilizers (for drip fertigation). Exact nutrient percentages must come from the verified Fertilizer Master Catalog (FCO-compliant).
* **Application Methods**: Basal incorporation, top-dressing (split), band placement, drip fertigation, and foliar spray.
* **Nutrient Balance & Residual Credit**:
  * Net requirement = Gross crop requirement (adjusted for soil status / STCR target) minus credited nutrients from prior applications in the current cycle.
  * **[Needs Agronomist Validation]**: Nutrient use efficiency / availability factors by application method, soil pH, and time elapsed since prior application.

---

## 4. Crop Growth Stages & Regional/Seasonal Context

* **Seasons**: `Kharif` (monsoon), `Rabi` (winter), `Summer` (zaid), and `Perennial`.
* **Pilot Crop — Nashik Rabi Onion**:
  * Key lifecycle stages: Nursery/Transplanting (Basal), Vegetative Growth, Bulb Initiation, Bulb Development, Maturity/Pre-harvest.
  * **[Needs Agronomist Validation]**: Exact stage-wise DAS/DAT boundaries, NPK + Sulphur split percentages, and late-season Nitrogen cutoff rules (to prevent bolting/storage loss).
* **Regional Variations**: Soil types, rainfall patterns, and irrigation availability differ across Maharashtra agro-climatic zones (e.g., Western Maharashtra vs. Vidarbha vs. Marathwada). Rules in `agricultural-rules/india/maharashtra/` must be scoped by agro-climatic zone or district where applicable.

---

## 5. Agricultural Safety Limitations (Mandatory Guardrails)

1. **Maximum Safe Dosage Caps**: Prevent root burn, salt accumulation (high EC), and nitrate leaching. **[Needs Agronomist Validation]**
2. **pH & Compatibility Constraints**: Avoid incompatible fertilizer mixes or acidifying/alkalizing products on extreme-pH soils. **[Needs Agronomist Validation]**
3. **Stale Soil Report Handling**: Warn users when soil tests exceed agronomic validity windows. **[Needs Agronomist Validation]**

---

## 6. Authoritative Reference Sources

All rules encoded in `agricultural-rules/` must cite one or more of:
* **ICAR** (Indian Council of Agricultural Research) & **ICAR-DOGR** (Directorate of Onion and Garlic Research, Rajgurunagar, Pune)
* **State Agricultural Universities** (e.g., **MPKV**, Rahuri; **PDKV**, Akola; **VNMKV**, Parbhani; **BSKKV**, Dapoli)
* **Department of Agriculture, Government of Maharashtra** & **Soil Health Card (SHC) Portal** (GoI)
* **FAO** (Food and Agriculture Organization) plant nutrition guidelines
* **Peer-reviewed agricultural journals**
