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

### ISS-004: API Contract Undefined

| Field | Value |
|---|---|
| **ID** | ISS-004 |
| **Status** | OPEN |
| **Severity** | VERIFICATION |
| **Title** | Backend API contract not yet defined |
| **Description** | The API endpoints, authentication method, request/response format for assessment submission and history retrieval are not yet specified. |
| **Expected Behavior** | API contract documented so real backend data layer can be connected. |
| **Actual Behavior** | API contract unknown — typed mock repository implementations are used for offline-first local validation. |
| **Reproduction** | Review ARCHITECTURE.md API boundaries section. |
| **Impact** | Data layer uses mock implementations until real backend API is defined. |
| **Resolution** | Clean interfaces defined; ready for real API client when endpoints are ready. |
| **Validation** | Repository implementations can connect to real API without modifying screen layers. |

---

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
| VERIFICATION | 1 | 4 |
| **Total** | **1** | **5** |
