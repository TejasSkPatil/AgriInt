# AgriInt — User Stories

> **Status**: Proposed (Phase 1) | Format: `As a [user], I want to [action], so that [benefit]` with Given-When-Then acceptance criteria.

---

## Farmer Stories

### US-001: Farmer Registration & Language Selection (`Priority: Must Have`)
* **Story**: As a farmer, I want to register and choose my preferred language (English, Marathi, or Hindi), so that I can use the platform comfortably.
* **Preconditions**: User has internet access and is not logged in.
* **Main Workflow**: Open registration → enter name, phone/email, password, language, consent → submit → account created.
* **Alternative**: Switch language before registering.
* **Exception**: Duplicate phone/email → show localized error; missing consent → block submission.
* **Acceptance Criteria**:
  * **Given** a new farmer on the registration screen with valid details and consent checked, **When** they submit, **Then** their account is created with role `Farmer` and UI renders in their chosen language.
* **Dependencies**: Module 01, Module 16.

### US-002: Farm & Field Creation (`Priority: Must Have`)
* **Story**: As a farmer, I want to register my farms and fields in acres or hectares, so that recommendations match my exact land size.
* **Preconditions**: Authenticated as `Farmer`.
* **Main Workflow**: Navigate to Farms → add farm location → add field with area, unit, soil type, irrigation → save.
* **Alternative**: Edit existing field area or irrigation type.
* **Exception**: Area ≤ 0 → reject with validation message.
* **Acceptance Criteria**:
  * **Given** an authenticated farmer, **When** they create a field of `2.5 acres`, **Then** the system stores the canonical hectare equivalent and displays `2.5 acres` accurately.
* **Dependencies**: Module 02.

### US-003: Crop Cycle Registration (`Priority: Must Have`)
* **Story**: As a farmer, I want to select my crop, variety, season, and sowing date for a field, so that the system tracks its growth stage.
* **Preconditions**: Field exists.
* **Main Workflow**: Select field → choose crop (e.g., Onion), variety, Rabi season, sowing date, previous crop → save.
* **Alternative**: Update sowing date if delayed.
* **Exception**: Overlapping active crop on same field → prompt confirmation.
* **Acceptance Criteria**:
  * **Given** a registered field, **When** the farmer saves a Rabi Onion crop with a valid sowing date, **Then** the system computes the current growth stage and displays it on the dashboard.
* **Dependencies**: Module 03.

### US-004: Manual Soil Health Data Entry (`Priority: Must Have`)
* **Story**: As a farmer, I want to enter values from my Soil Health Card manually, so that I can get a personalized recommendation even without OCR.
* **Preconditions**: Field exists.
* **Main Workflow**: Open Soil Analysis → select field → enter test date, pH, EC, OC, N, P, K, micronutrients + units → save.
* **Alternative**: Save partial optional micronutrients while providing required core values.
* **Exception**: pH outside `0–14` → show inline validation error.
* **Acceptance Criteria**:
  * **Given** valid soil test inputs, **When** the farmer submits, **Then** values are normalized, classified (Low/Medium/High), and linked to the field.
* **Dependencies**: Module 04.

### US-005: Soil Report OCR Upload & Confirmation (`Priority: Should Have — V2`)
* **Story**: As a farmer, I want to upload a photo or PDF of my soil report and confirm extracted values, so that I save typing time without risking OCR mistakes.
* **Preconditions**: Field exists.
* **Main Workflow**: Upload image/PDF → system runs OCR → displays extracted values with confidence → farmer confirms/edits → save.
* **Alternative**: Discard OCR and switch to manual entry.
* **Exception**: Blurry/unreadable image → prompt re-upload or manual entry.
* **Acceptance Criteria**:
  * **Given** an uploaded soil report, **When** OCR finishes, **Then** extracted values remain `pending_confirmation` and cannot generate a recommendation until the farmer confirms them.
* **Dependencies**: Module 04, Vision/OCR.

### US-006: Fertilizer Application History Logging (`Priority: Must Have`)
* **Story**: As a farmer, I want to record fertilizers I already applied this season (or confirm none were applied), so that I do not over-apply nutrients.
* **Preconditions**: Active crop cycle exists.
* **Main Workflow**: Open History → select product/grade, quantity, date, method, treated area (or mark confirmed zero) → save.
* **Alternative**: Leave history as `unknown` if records are unavailable.
* **Exception**: Treated area > field area or duplicate same-day entry → warn/block.
* **Acceptance Criteria**:
  * **Given** an active crop cycle, **When** the farmer logs `50 kg Urea` on `1 ha`, **Then** cumulative applied Nitrogen updates and `unknown` status is cleared.
* **Dependencies**: Module 05.

### US-007: Generate Fertilizer Recommendation & Cost Plan (`Priority: Must Have`)
* **Story**: As a farmer, I want to generate a stage-wise fertilizer plan with estimated cost and local-language explanation, so that I know what to buy and when to apply it.
* **Preconditions**: Confirmed soil report, active crop, approved rules exist.
* **Main Workflow**: Click Generate Plan → system evaluates rules, subtracts prior history, computes product quantities & cost → displays stage-wise plan.
* **Alternative**: Plan is flagged for Expert Review if edge-case conditions apply.
* **Exception**: Missing soil report → prompt soil entry first.
* **Acceptance Criteria**:
  * **Given** confirmed soil data, crop cycle, and approved rules, **When** the farmer requests a plan, **Then** a reproducible, stage-wise fertilizer plan with bag counts, cost, and rule citations is generated.
* **Dependencies**: Modules 06, 07, 08.

### US-008: Export Recommendation Report (`Priority: Must Have`)
* **Story**: As a farmer, I want to download a PDF summary of my soil health and fertilizer plan in my language, so that I can share it with my input dealer or family.
* **Preconditions**: Recommendation exists.
* **Main Workflow**: Click Export PDF → download localized report.
* **Acceptance Criteria**:
  * **Given** an approved recommendation, **When** the farmer exports PDF, **Then** the file includes field details, stage-wise quantities, cost, rule version, and approval status.
* **Dependencies**: Module 12, Module 16.

### US-009: Submit Yield & Feedback (`Priority: Should Have — V2`)
* **Story**: As a farmer, I want to record my actual harvest yield and feedback after the season, so that future recommendations improve.
* **Preconditions**: Past recommendation exists.
* **Acceptance Criteria**:
  * **Given** a completed crop cycle, **When** the farmer submits yield and rating, **Then** it is linked to the recommendation snapshot for expert/ML review.
* **Dependencies**: Module 15.

---

## Agricultural Expert Stories

### US-010: Review & Approve Flagged Recommendations (`Priority: Must Have`)
* **Story**: As an agricultural expert, I want to review flagged recommendations and approve or override them with scientific rationale, so that farmers never receive unsafe advice.
* **Preconditions**: Authenticated as `Agricultural Expert`.
* **Main Workflow**: Open Review Queue → inspect soil, history, rule output → approve or edit quantities + add rationale → publish.
* **Exception**: Rejecting without a reason → block submission.
* **Acceptance Criteria**:
  * **Given** a flagged recommendation, **When** an expert approves or overrides it with rationale, **Then** a new approved version is released to the farmer and logged in the audit trail.
* **Dependencies**: Module 15.

### US-011: Manage & Version Agricultural Rules (`Priority: Must Have`)
* **Story**: As an agricultural expert, I want to author and approve versioned crop/region rules with scientific citations, so that platform logic stays scientifically valid.
* **Preconditions**: Authenticated as `Agricultural Expert`.
* **Acceptance Criteria**:
  * **Given** a draft rule with valid schema and citation, **When** the expert approves it, **Then** it becomes the active rule version while older versions remain archived for reproducibility.
* **Dependencies**: Module 06.

---

## Administrator Stories

### US-012: Manage Master Catalogs & Users (`Priority: Must Have`)
* **Story**: As an administrator, I want to manage crops, fertilizer grades, market prices, user roles, and audit logs, so that the platform remains accurate and secure.
* **Preconditions**: Authenticated as `Administrator`.
* **Acceptance Criteria**:
  * **Given** an admin updating a fertilizer price, **When** saved, **Then** new recommendations use the updated price while historical snapshots remain unchanged, and an audit log entry is recorded.
* **Dependencies**: Module 14.
