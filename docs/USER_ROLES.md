# AgriInt — User Roles, Permissions & RBAC Matrix

> **Status**: Proposed (Phase 1)

---

## 1. Role Definitions

### 1.1 Farmer
* **Responsibilities**: Maintain accurate farm/field profiles, upload or enter soil test reports, confirm OCR values, log fertilizer applications, follow/adapt recommendations, and report harvest feedback.
* **Dashboard**: My Farms & Fields, Active Crop Stage, Latest Soil Health Summary, Current Fertilizer Plan & Cost, Upcoming Reminders.
* **Data Ownership & Visibility**: Owns their personal profile, farms, fields, soil reports, application logs, and feedback. Cannot view other farmers' data.
* **Auth**: Phone/email + password (or OTP in future), session token; explicit consent for data processing.

### 1.2 Agricultural Expert / Agronomist
* **Responsibilities**: Author/review regional & crop rules, attach scientific citations, review flagged or low-confidence recommendations, provide expert corrections, and validate domain datasets.
* **Dashboard**: Pending Recommendation Review Queue, Rule Versioning & Approval Status, Farmer Feedback & Effectiveness Metrics.
* **Data Ownership & Visibility**: Can view anonymized or review-assigned farm/soil/recommendation records; cannot alter farmer personal account settings or system admin configs.
* **Auth**: Strong password + role-verified account (MFA recommended in production).

### 1.3 Administrator
* **Responsibilities**: Manage user accounts/roles, crop & variety catalogs, fertilizer composition & regional price databases, rule publication lifecycle, ML dataset governance, system monitoring, and audit logs.
* **Dashboard**: User & Role Directory, Master Catalogs (Crops, Fertilizers, Prices), System Health & API Logs, Audit Trail.
* **Data Ownership & Visibility**: Full operational governance and audit log access; sensitive farmer PII access is logged and restricted to support/compliance needs.
* **Auth**: Strong password + mandatory MFA in production + audit-logged privileged actions.

---

## 2. Role-Based Access Control (RBAC) Matrix

| Resource / Action | Farmer | Agricultural Expert | Administrator |
|---|---|---|---|
| **Register / Manage Own Profile & Consent** | Allow (Own) | Allow (Own) | Allow (Own) |
| **Manage Users & Assign Roles** | Deny | Deny | Allow |
| **Create / Edit / View Farms & Fields** | Allow (Own) | Read (Assigned/Review) | Read (Support/Audit) |
| **Manage Crops & Growth Stages on Field** | Allow (Own) | Read (Assigned/Review) | Read |
| **Upload / Enter / Confirm Soil Reports** | Allow (Own) | Read (Assigned/Review) | Read |
| **Log Fertilizer Application History** | Allow (Own) | Read (Assigned/Review) | Read |
| **Request Fertilizer Recommendation** | Allow (Own) | Allow (Test/Sandbox) | Deny |
| **Review / Approve / Override Recommendations** | Deny | Allow | Deny (Audit only) |
| **Author / Edit Draft Agricultural Rules** | Deny | Allow | Allow (Metadata) |
| **Approve / Publish Agricultural Rules** | Deny | Allow (Domain Sign-off) | Allow (Release Gate) |
| **Manage Crop & Fertilizer Master Catalogs** | Read | Read / Propose | Allow |
| **Manage Market Price Tables** | Read | Read | Allow |
| **View / Export Own Reports (PDF)** | Allow (Own) | Allow (Reviewed) | Read (Audit) |
| **Submit Yield & Effectiveness Feedback** | Allow (Own) | Read (Aggregated) | Read (Aggregated) |
| **Access System Monitoring & Audit Logs** | Deny | Deny | Allow |

---

## 3. Authorization Rules

1. **Ownership Enforcement**: Every farmer-scoped endpoint validates `resource.owner_id == current_user.id`.
2. **Separation of Duties**: Administrators cannot unilaterally approve agronomic science rules without Expert sign-off; Experts cannot delete user accounts or alter audit logs.
3. **Immutable Audit Trail**: All role changes, rule approvals, and expert overrides write an immutable audit entry (`actor_id`, `timestamp`, `action`, `before`, `after`).
