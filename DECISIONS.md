# CareScan — Decision Log

This document records durable architectural, product, and engineering decisions for the CareScan Patient Mobile Application.

**Rules**:
- Decisions are immutable once `ACCEPTED` (they can be superseded by a new decision, not edited).
- Status: `PROPOSED` | `ACCEPTED` | `SUPERSEDED` | `REJECTED`
- Include rationale and alternatives to provide future context.

---

## DEC-001: New Independent Project

| Field | Value |
|---|---|
| **ID** | DEC-001 |
| **Date** | 2026-08-29 |
| **Status** | ACCEPTED |
| **Context** | The CareScan Patient Mobile Application needs a clean workspace to establish the project without inheriting technical debt, design decisions, or implementation patterns from any prior project. |
| **Decision** | CareScan starts as a new, independent project in `/Users/pratyakshranjan/workinggggg`. No code, documentation, configuration, or design decisions are migrated or referenced from any prior project (including QuOra). |
| **Rationale** | A clean start ensures the project is built on current requirements and the current Stitch design, not outdated assumptions. |
| **Consequences** | All architecture, code, and configuration must be created from scratch. No shortcuts from prior work. |
| **Alternatives** | Fork/migrate from prior project — rejected due to risk of inheriting outdated design and technical debt. |

---

## DEC-002: Workspace Isolation

| Field | Value |
|---|---|
| **ID** | DEC-002 |
| **Date** | 2026-08-29 |
| **Status** | ACCEPTED |
| **Context** | The workspace `/Users/pratyakshranjan/workinggggg` must be the sole project workspace. Other directories (e.g., `/Users/pratyakshranjan/QuOra`) are out of scope. |
| **Decision** | All project operations are confined to the `workinggggg` workspace. No inspection, comparison, or reuse of files from other project directories. |
| **Rationale** | Prevents accidental contamination from prior project code or decisions. |
| **Consequences** | Agents must not access, reference, or copy from other workspaces. |
| **Alternatives** | Shared workspace — rejected to maintain project isolation. |

---

## DEC-003: Previous QuOra Project Out of Scope

| Field | Value |
|---|---|
| **ID** | DEC-003 |
| **Date** | 2026-08-29 |
| **Status** | ACCEPTED |
| **Context** | A prior project (QuOra) exists elsewhere. It must not influence CareScan. |
| **Decision** | QuOra is treated as nonexistent for this project. No migration, reference, comparison, or reuse of any kind. |
| **Rationale** | CareScan must be built on its own requirements and current design, not on legacy implementation. |
| **Consequences** | Potentially longer initial setup, but cleaner foundation. |
| **Alternatives** | Selective migration — rejected per explicit project requirement. |

---

## DEC-004: Current Stitch Design as Visual Source of Truth

| Field | Value |
|---|---|
| **ID** | DEC-004 |
| **Date** | 2026-08-29 |
| **Status** | ACCEPTED |
| **Context** | The app's UI must faithfully implement a visual design. Multiple versions of design may exist (old screenshots, prior implementation, current Stitch). |
| **Decision** | The current approved Google Stitch project ("CareScan Mobile Patient Portal") is the authoritative visual source of truth. Prior screenshots or implementations do not override it. |
| **Rationale** | Single authoritative source prevents design drift and conflicting implementations. |
| **Consequences** | When Stitch cannot be inspected, values must be marked `VERIFY WITH STITCH` rather than guessed. UI may require revision when Stitch is inspected. |
| **Alternatives** | Use prior implementation as reference — rejected because it may not reflect current design. |

---

## DEC-005: Flutter / Dart Implementation Technology

| Field | Value |
|---|---|
| **ID** | DEC-005 |
| **Date** | 2026-08-29 |
| **Status** | ACCEPTED |
| **Context** | The application needs a cross-platform mobile framework targeting Android and iOS. |
| **Decision** | Use Flutter with Dart for the CareScan patient application. |
| **Rationale** | Flutter provides cross-platform support, strong widget system, good performance, and active ecosystem. Explicitly specified as the project technology. |
| **Consequences** | All application code is Dart. Platform-specific code uses Flutter's platform channel mechanism when needed. |
| **Alternatives** | React Native, native Android+iOS — not considered; Flutter specified by project requirements. |

---

## DEC-006: Human-Created AAS Skills as External Expertise

| Field | Value |
|---|---|
| **ID** | DEC-006 |
| **Date** | 2026-08-29 |
| **Status** | ACCEPTED |
| **Context** | The project uses human-created Agentic Awesome Skills (AAS) located in `.agent/skills/` as engineering and design guidance. |
| **Decision** | AAS skills remain the external expertise layer, provided and managed separately by the user. AI agents must not create, modify, copy, or recreate SKILL.md files. |
| **Rationale** | Skills are human-curated expertise. AI-generated replacements would dilute their value and create confusion. |
| **Consequences** | Agents use skills as-is for guidance. Project documentation (PROJECT.md, DESIGN.md, etc.) is separate from skills. |
| **Alternatives** | AI-generated skills — rejected per explicit project rule. |

---

## DEC-007: Project Documentation Separate from Skills

| Field | Value |
|---|---|
| **ID** | DEC-007 |
| **Date** | 2026-08-29 |
| **Status** | ACCEPTED |
| **Context** | The project needs both engineering guidance (skills) and project-specific documentation (requirements, architecture, design, tasks, issues, decisions). |
| **Decision** | Project documentation files (PROJECT.md, REQUIREMENTS.md, ARCHITECTURE.md, etc.) are maintained at the project root, separate from `.agent/skills/`. They serve different purposes. |
| **Rationale** | Skills are reusable engineering expertise. Project docs are project-specific control files. Mixing them creates confusion. |
| **Consequences** | Clear separation of concerns. Skills inform engineering. Project docs control the specific CareScan implementation. |
| **Alternatives** | Embed project docs in skills — rejected for clarity. |

---

## DEC-008: Atomic Task Execution

| Field | Value |
|---|---|
| **ID** | DEC-008 |
| **Date** | 2026-08-29 |
| **Status** | ACCEPTED |
| **Context** | Large monolithic implementation steps are error-prone and hard to validate. |
| **Decision** | Implementation uses atomic tasks — small, independently understandable, testable, and validatable units of work. |
| **Rationale** | Atomic tasks reduce risk, simplify validation, and make progress trackable. |
| **Consequences** | More tasks in TASKS.md, but each is safer and easier to verify. |
| **Alternatives** | Large feature-level tasks — rejected because they're harder to validate incrementally. |

---

## DEC-009: No Invented Clinical Functionality

| Field | Value |
|---|---|
| **ID** | DEC-009 |
| **Date** | 2026-08-29 |
| **Status** | ACCEPTED |
| **Context** | CareScan handles health-related image assessment. It is critical that no clinical behavior is fabricated. |
| **Decision** | Clinical, ML, diagnostic, or medical functionality must not be invented. If backend/ML behavior is unavailable, use a clean abstraction (UI → Service Interface → Mock). Mock data must be clearly identifiable as test data. |
| **Rationale** | Invented clinical functionality could mislead users or create liability. |
| **Consequences** | UI development proceeds with mock services. Real clinical behavior comes only from confirmed backend/ML integration. |
| **Alternatives** | Simulate realistic-looking results — rejected due to safety and trust concerns. |

---

## Decision Template

```
## DEC-XXX: [Title]

| Field | Value |
|---|---|
| **ID** | DEC-XXX |
| **Date** | YYYY-MM-DD |
| **Status** | PROPOSED |
| **Context** | [Why this decision is needed] |
| **Decision** | [What was decided] |
| **Rationale** | [Why this option was chosen] |
| **Consequences** | [What follows from this decision] |
| **Alternatives** | [What else was considered and why it was rejected] |
```
## DEC-010: Centralized Routing with go_router

| Field | Value |
|---|---|
| **ID** | DEC-010 |
| **Date** | 2026-08-29 |
| **Status** | ACCEPTED |
| **Context** | The app requires centralized declarative routing to handle navigation between the Home Dashboard, Blogs, Camera Scan, History, Profile, and other assessment screens. |
| **Decision** | Use `go_router` for centralized routing. Define routes for all confirmed top-level destinations in `app_router.dart`. |
| **Rationale** | `go_router` provides robust declarative routing as specified by `ARCHITECTURE.md`, enabling clean deep linking and simplified navigation logic compared to Navigator 2.0. |
| **Consequences** | `go_router` becomes a core dependency. All navigation must use `context.go()` or `context.push()` instead of raw `Navigator` methods. |
| **Alternatives** | Custom Navigator 2.0 (rejected as overly complex), standard Navigator 1.0 (rejected per architecture's declarative requirement). |

---

## DEC-011: Unit Test File Co-location Layout

| Field | Value |
|---|---|
| **ID** | DEC-011 |
| **Date** | 2026-08-29 |
| **Status** | ACCEPTED |
| **Context** | T-TEST-01 prescribed `test/unit/` as the validation path. All required unit tests for models, error types, and result pattern were written adjacent to their sources (`test/core/errors/`, `test/features/assessment/models/`, `test/features/settings/models/`). |
| **Decision** | Retain tests co-located under `test/` mirroring the `lib/` structure. Do not create a flat `test/unit/` directory. |
| **Rationale** | Co-location is idiomatic in Dart/Flutter projects and was the layout established when T-ARCH-02 and T-DATA-01 tests were written. Moving tests to `test/unit/` would be pure reorganisation with no coverage gain, violating the minimal-change rule. All tests pass under `flutter test`. |
| **Consequences** | The TASKS.md validation command `flutter test test/unit/` is not literally honoured; `flutter test` (full suite) is used instead. |
| **Alternatives** | Move all unit tests to `test/unit/` — rejected as speculative reorganisation with no functional benefit. |

---

## DEC-012: FastAPI & Qiskit Aer Stack for Group 3 Backend and QML Engine

| Field | Value |
|---|---|
| **ID** | DEC-012 |
| **Date** | 2026-08-30 |
| **Status** | ACCEPTED |
| **Context** | Group 3 requires an asynchronous API gateway and a local-first, hardware-aware Quantum Machine Learning pipeline implementing amplitude encoding and a Variational Quantum Classifier (VQC). |
| **Decision** | Use FastAPI + Pydantic v2 + SQLAlchemy for backend services and Qiskit + Qiskit Aer (`AerSimulator`) for quantum circuit execution. Real IBM Quantum credentials remain strictly optional and are never required for local dev or tests. |
| **Rationale** | Qiskit and Qiskit Aer provide exact compliance with the research methodology in `QuOra.pdf` (parameterized $R_z(\psi)R_y(\phi)$ rotations, hardware coupling topology, and Pauli-$Z$ measurement). Decoupling the execution layer ensures simulation runs with zero cloud credentials. |
| **Consequences** | Python backend and QML algorithms execute locally and can be containerized via Docker Compose. |
| **Alternatives** | PennyLane (rejected to maintain direct alignment with Qiskit NISQ hardware transpilation); Custom matrix simulator (rejected per project constraint). |

---

## DEC-013: Relational Data Model and HL7 FHIR R4 Interoperability

| Field | Value |
|---|---|
| **ID** | DEC-013 |
| **Date** | 2026-08-30 |
| **Status** | ACCEPTED |
| **Context** | The backend must persist screening events with data minimization and provide interoperable clinical records matching Group 1's Flutter client contract and healthcare data exchange standards. |
| **Decision** | Implement SQLite/PostgreSQL tables using UUID v4 pseudonymous keys (`patients`, `screenings`, `screening_results`, `audit_logs`). Pydantic models expose camelCase aliases matching Group 1 Flutter models (`assessmentId`, `riskLevel`, `details`) and export HL7 FHIR R4 `Observation` and `RiskAssessment` resources. |
| **Rationale** | Ensures zero friction with Group 1's Flutter models while meeting clinical compliance, auditability, and interoperability requirements. |
| **Consequences** | Seamless integration between frontend and backend with full FHIR compliance. |
| **Alternatives** | Raw unstructured JSON blobs — rejected due to lack of type safety and query performance. |

---

## DEC-014: Standard Dart HTTP Client and Remote Integration Layer

| Field | Value |
|---|---|
| **ID** | DEC-014 |
| **Date** | 2026-08-30 |
| **Status** | ACCEPTED |
| **Context** | Flutter mobile client requires communication with FastAPI backend endpoints (`/api/screening/analyze` and `/api/patients/{id}/history`) across Android emulator, iOS simulator, and physical iPhone with robust error translation. |
| **Decision** | Use standard library `dart:io` `HttpClient` in `AssessmentRemoteDataSourceImpl` with `ApiConstants` dynamic base URL resolution (`10.0.2.2:8000` on Android emulator, `localhost:8000` on iOS simulator, configurable `--dart-define=BACKEND_BASE_URL` or `setBaseUrl` for physical devices). Translate socket/timeout exceptions to `NetworkFailure` and non-2xx status to `ServerFailure` within `ApiAssessmentRepository`. |
| **Rationale** | Avoids introducing heavy external networking packages when standard Dart libraries fulfill all timeout, JSON serialization, and streaming requirements cleanly. Preserves domain `Result<T>` pattern and allows `MockAssessmentRepository` to remain intact for tests. |
| **Consequences** | Zero dependency bloat in `pubspec.yaml`; clean separation between data source and domain repository. |
| **Alternatives** | Dio / Http package (rejected to avoid unnecessary dependency churn). |


