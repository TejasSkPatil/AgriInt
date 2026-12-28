# AgriInt — Use Cases

> **Status**: Proposed (Phase 1)

---

## 1. System Use-Case Diagram

```mermaid
flowchart LR
    Farmer(["Farmer"])
    Expert(["Agricultural Expert"])
    Admin(["Administrator"])

    UC1["Register & Manage Profile"]
    UC2["Manage Farms, Fields & Crops"]
    UC3["Enter / Upload Soil Report"]
    UC4["Log Fertilizer History"]
    UC5["Generate Fertilizer Plan & Cost"]
    UC6["Export Localized PDF Report"]
    UC7["Submit Yield Feedback"]
    UC8["Review & Approve Recommendations"]
    UC9["Author & Approve Agronomic Rules"]
    UC10["Manage Catalogs, Users & Audit Logs"]

    Farmer --> UC1
    Farmer --> UC2
    Farmer --> UC3
    Farmer --> UC4
    Farmer --> UC5
    Farmer --> UC6
    Farmer --> UC7

    Expert --> UC1
    Expert --> UC8
    Expert --> UC9

    Admin --> UC1
    Admin --> UC10
```

---

## 2. Core Use-Case Specifications

### UC-01: Generate Personalized Fertilizer Recommendation
* **Primary Actor**: Farmer (Secondary: Agricultural Expert if flagged)
* **Preconditions**: Farmer authenticated; field & active crop exist; confirmed soil report exists; approved rules exist for crop/region.
* **Main Flow**:
  1. Farmer selects field/crop cycle and requests recommendation.
  2. System loads confirmed soil report, prior fertilizer history, and active approved rule version.
  3. System calculates net nutrient deficit, maps to available fertilizer products, computes cost, and runs safety checks.
  4. If all safety & confidence checks pass, system publishes recommendation; otherwise it flags for Expert Review (`UC-02`).
* **Postconditions**: Immutable recommendation snapshot saved and viewable in `en`/`mr`/`hi`.

### UC-02: Expert Review of Flagged Recommendation
* **Primary Actor**: Agricultural Expert
* **Preconditions**: Recommendation status is `pending_expert_review`.
* **Main Flow**:
  1. Expert opens review queue and inspects inputs, rule trace, and flag reason.
  2. Expert approves as-is or creates a revised version with modified quantities and mandatory rationale.
* **Postconditions**: Status becomes `approved`, farmer is notified, and audit log is recorded.

### UC-03: Master Catalog & Rule Governance
* **Primary Actor**: Administrator & Agricultural Expert
* **Preconditions**: Authenticated with appropriate RBAC role.
* **Main Flow**:
  1. Admin updates fertilizer grades/prices or crop metadata.
  2. Expert authors/approves new rule version with scientific citations.
* **Postconditions**: Catalog/rule updates take effect for future plans without mutating historical snapshots.
