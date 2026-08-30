# CareScan — Issue Tracker

This document tracks genuine discovered defects, blockers, and verification items for the CareScan Patient Mobile Application.

**Rules**:
- Only record actual discovered issues — do not invent bugs.
- Unknown requirements are recorded as verification items, not fake defects.
- Status: `OPEN` | `IN PROGRESS` | `RESOLVED` | `CLOSED` | `WONT FIX`
- Severity: `CRITICAL` | `HIGH` | `MEDIUM` | `LOW` | `VERIFICATION`

---

## Issue Template

```
### ISS-XXX: [Title]

| Field | Value |
|---|---|
| **ID** | ISS-XXX |
| **Status** | OPEN |
| **Severity** | MEDIUM |
| **Title** | [Title] |
| **Description** | [What is the issue] |
| **Expected Behavior** | [What should happen] |
| **Actual Behavior** | [What actually happens] |
| **Reproduction** | [Steps to reproduce] |
| **Impact** | [Effect on users/project] |
| **Resolution** | [How it was fixed, or N/A] |
| **Validation** | [How to verify it's fixed] |
```

---

## Open Issues

*(No open critical or blocking issues at this stage)*

---

## Resolved Issues

### ISS-004: API Contract Undefined

| Field | Value |
|---|---|
| **ID** | ISS-004 |
| **Status** | RESOLVED |
| **Severity** | VERIFICATION |
| **Title** | Backend API contract defined and implemented |
| **Description** | The API endpoints, authentication method, request/response format for assessment submission and history retrieval were pending implementation. |
| **Expected Behavior** | FastAPI endpoints implemented matching Group 1 Flutter models and HL7 FHIR R4 standard. |
| **Actual Behavior** | Fully implemented in `backend/routes/screening_routes.py` and validated via `tests/test_api.py` and `tests/test_e2e.py`. |
| **Reproduction** | POST `/api/screening/analyze`, GET `/api/screening/{id}`, GET `/api/results/{id}`, GET `/api/patients/{id}/history`, GET `/api/screening/{id}/fhir`. |
| **Impact** | Seamless end-to-end integration between Flutter client and FastAPI backend. |
| **Resolution** | Pydantic v2 schemas configured with AliasChoices matching Group 1 Flutter JSON keys (`assessmentId`, `riskLevel`, `details`). |
| **Validation** | All 13 pytest unit and integration tests pass. |


## Resolved Issues

### ISS-001: Flutter Project Not Yet Initialized

| Field | Value |
|---|---|
| **ID** | ISS-001 |
| **Status** | RESOLVED |
| **Severity** | VERIFICATION |
| **Title** | Flutter project not yet initialized in workspace |
| **Description** | The workspace does not contain a Flutter project (`pubspec.yaml`, `lib/`, etc.). |
| **Expected Behavior** | Workspace contains a valid Flutter project. |
| **Actual Behavior** | Project initialized and verified. |
| **Resolution** | Project initialized with complete Clean Architecture and design tokens. |
| **Validation** | `flutter analyze` passes. All tests pass. |

### ISS-002: Stitch Design Token Values Not Yet Extracted

| Field | Value |
|---|---|
| **ID** | ISS-002 |
| **Status** | RESOLVED |
| **Severity** | VERIFICATION |
| **Title** | Exact Stitch design token values require inspection |
| **Description** | Extracted color, typography, spacing, and shape tokens from the current Stitch designs. |
| **Expected Behavior** | Design tokens in code match the current approved Stitch design. |
| **Actual Behavior** | Tokens codified in `AppColors`, `AppTypography`, `AppSpacing`, `AppShapes`, and `AppTheme`. |
| **Resolution** | Full Stitch project inspected and verified across all 7 screens. |
| **Validation** | Design system tests and UI visual checks pass. |

### ISS-003: Navigation Pattern Unconfirmed

| Field | Value |
|---|---|
| **ID** | ISS-003 |
| **Status** | RESOLVED |
| **Severity** | VERIFICATION |
| **Title** | Primary navigation pattern requires Stitch confirmation |
| **Description** | Whether the app uses bottom navigation, drawer, or another pattern. |
| **Expected Behavior** | Navigation pattern is confirmed and documented. |
| **Actual Behavior** | Confirmed bottom navigation bar with central FAB. |
| **Resolution** | Implemented using `go_router` and `StatefulShellRoute.indexedStack`. |
| **Validation** | Navigation tests pass. |

### ISS-005: State Management Approach Not Finalized

| Field | Value |
|---|---|
| **ID** | ISS-005 |
| **Status** | RESOLVED |
| **Severity** | VERIFICATION |
| **Title** | State management library decision pending |
| **Description** | The specific state management approach needs to be selected. |
| **Expected Behavior** | Clean state management pattern with error/loading/success handling. |
| **Actual Behavior** | State management implemented via typed `AsyncState` + `Result` + `Repository` pattern. |
| **Resolution** | Standard reactive state pattern implemented without external bloated dependencies. |
| **Validation** | T-DATA-04 complete, all screen state transitions tested. |

### ISS-006: Camera Scan Design Missing

| Field | Value |
|---|---|
| **ID** | ISS-006 |
| **Status** | RESOLVED |
| **Severity** | HIGH |
| **Title** | Camera Scan UI missing from Stitch |
| **Description** | Camera Scan screen presence verified from Stitch project 4290608824728960355. |
| **Expected Behavior** | Stitch contains HTML design for Camera Scan interface. |
| **Actual Behavior** | Confirmed present and implemented faithfully. |
| **Resolution** | Re-inspected Stitch project and implemented T-SCREEN-02. |
| **Validation** | CameraScanScreen matches Stitch specs with hardware preview, animated scan line, and permission handling. |

---

## Summary

| Severity | Open | Resolved |
|---|---|---|
| CRITICAL | 0 | 0 |
| HIGH | 0 | 1 |
| MEDIUM | 0 | 0 |
| LOW | 0 | 0 |
| VERIFICATION | 0 | 5 |
| **Total** | **0** | **6** |

