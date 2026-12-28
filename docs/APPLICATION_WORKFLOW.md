# AgriInt — Application Workflows

> **Status**: Proposed (Phase 1)

---

## 1. Overall Application Workflow

```mermaid
flowchart TD
    A["Farmer Registration"] --> B["Farm Creation"]
    B --> C["Field Registration"]
    C --> D["Crop Selection"]
    D --> E{"Soil Report Input"}
    E -->|Manual| G["Data Validation"]
    E -->|Upload V2| F["OCR Extraction"]
    F --> F2["Farmer Confirmation"]
    F2 --> G
    D --> H["Previous Fertilizer History"]
    H --> G
    G --> I["Agricultural Rule Evaluation"]
    I --> J["Nutrient Requirement Calculation"]
    J --> K["ML Prediction where Validated V2"]
    K --> L["Fertilizer Selection"]
    L --> M["Budget Optimization"]
    M --> N["Safety Validation"]
    N --> O{"Expert Review Required?"}
    O -->|Yes| P["Expert Review & Approval"]
    O -->|No| Q["Recommendation Generation"]
    P --> Q
    Q --> R["Report Generation"]
    R --> S["Application Tracking"]
    S --> T["Feedback & Yield Collection"]
    T --> U["Historical Analysis"]
```

---

## 2. Farmer Workflow

```mermaid
flowchart LR
    F1["Login / Select Language"] --> F2["Add Farm & Field"]
    F2 --> F3["Select Crop & Sowing Date"]
    F3 --> F4["Enter Soil Report"]
    F4 --> F5["Log Prior Fertilizers"]
    F5 --> F6["View Plan & Cost"]
    F6 --> F7["Export PDF & Apply"]
    F7 --> F8["Record Application & Yield"]
```

---

## 3. Soil Report Processing Workflow

```mermaid
flowchart TD
    S1["Input Choice"] -->|Manual Entry| S2["Validate Units & Ranges"]
    S1 -->|Image/PDF V2| S3["Preprocess & Run OCR"]
    S3 --> S4["Display Extracted Values + Confidence"]
    S4 --> S5["Farmer Confirms or Corrects"]
    S5 --> S2
    S2 --> S6["Normalize to Canonical Units"]
    S6 --> S7["Classify Low / Medium / High & Save"]
```

---

## 4. Fertilizer Recommendation Workflow

```mermaid
flowchart TD
    R1["Load Confirmed Soil + Crop Stage + History"] --> R2["Match Approved Rule Version"]
    R2 --> R3["Compute Gross Nutrient Target"]
    R3 --> R4["Subtract Credited Prior Nutrients"]
    R4 --> R5["Map Deficit to Fertilizer Products"]
    R5 --> R6["Split by Growth Stage"]
    R6 --> R7["Run Safety & Cap Checks"]
    R7 --> R8["Save Snapshot & Citations"]
```

---

## 5. ML Prediction Workflow (Version 2)

```mermaid
flowchart TD
    M1["Extract Validated Features"] --> M2{"Model Available & Features Complete?"}
    M2 -->|No| M3["Fallback to Deterministic Rule Baseline"]
    M2 -->|Yes| M4["Run Model Inference + Confidence"]
    M4 --> M5{"Confidence >= Threshold?"}
    M5 -->|No| M3
    M5 -->|Yes| M6["Combine with Rule Safety Bounds"]
```

---

## 6. Budget Optimization Workflow

```mermaid
flowchart TD
    B1["Nutrient Targets + Fertilizer Prices + Budget"] --> B2["Solve Minimum-Cost Combination"]
    B2 --> B3{"Meets Minimum Agronomic Floors?"}
    B3 -->|Yes| B4["Output Optimal Plan + Cost Breakdown"]
    B3 -->|No| B5["Output Best-Effort Alternative + Deficit Warning"]
```

---

## 7. Expert Review Workflow

```mermaid
flowchart TD
    E1["Flagged Plan Enters Queue"] --> E2["Expert Inspects Soil, History & Rule Trace"]
    E2 --> E3{"Decision"}
    E3 -->|Approve| E4["Mark Approved & Notify Farmer"]
    E3 -->|Override| E5["Create Revised Version + Mandatory Rationale"]
    E5 --> E4
    E3 -->|Reject| E6["Mark Rejected + Request Corrected Inputs"]
```

---

## 8. Administrator Workflow

```mermaid
flowchart LR
    A1["Manage Users & RBAC"] --> A2["Maintain Crop & Fertilizer Catalogs"]
    A2 --> A3["Update Regional Market Prices"]
    A3 --> A4["Publish Expert-Approved Rules"]
    A4 --> A5["Monitor Health & Audit Logs"]
```

---

## 9. Feedback Workflow

```mermaid
flowchart LR
    FB1["Season Harvest Completed"] --> FB2["Farmer Submits Actual Yield & Rating"]
    FB2 --> FB3["Link to Recommendation Snapshot"]
    FB3 --> FB4["Expert & ML Effectiveness Review"]
    FB4 --> FB5["Inform Future Rule & Model Updates"]
```
