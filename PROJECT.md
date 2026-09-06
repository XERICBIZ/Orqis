# ORQIS Patient Mobile Application

## Project Overview

**ORQIS** is a patient-facing mobile application that enables users to capture images of skin conditions, receive AI-assisted assessments, and track their assessment history over time.

This project is established as an independent Flutter application in the workspace `/Users/pratyakshranjan/workinggggg`. All implementation decisions begin fresh from current requirements and approved Stitch designs.

## Product Goal

Deliver a polished, accessible, and secure mobile application that allows patients to:

1. Capture or select images for skin condition assessment
2. View AI-generated assessment results
3. Track their assessment history
4. Manage profile, ABHA ID, and security settings

## Target Users

- **Primary**: Patients seeking convenient skin condition assessment from their mobile device
- **Secondary**: Healthcare system users directed to perform preliminary self-assessment

## Scope

### In Scope

- Main patient-facing screens and profile sub-screens (Home, Camera Scan, Image Preview, Analyzing, Assessment Result, Assessment History, Profile & Settings, Personal Information, ABHA ID, Privacy & Security)
- Camera capture and gallery image selection
- Image preview and confirmation workflow
- Assessment processing with loading/progress feedback
- Assessment result display
- Assessment history browsing and search/filtering
- Application settings and ABDM/ABHA profile management
- Offline/poor-network resilience
- Accessibility (WCAG-informed)
- Android and iOS platform support

### Out of Scope

- Doctor/provider-facing features
- Backend/API server implementation
- ML model training or deployment
- Clinical diagnosis logic (UI only — abstracted behind service interfaces)
- Admin panel or web portal
- Payment or billing
- Social features
- Flutter Web target

## Technology Stack

| Layer | Technology |
|---|---|
| Framework | Flutter |
| Language | Dart |
| Platforms | Android, iOS |
| Design Source | Google Stitch — "CareScan Mobile Patient Portal" |
| State Management | Clean Architecture with AsyncState / Result types |
| Navigation | go_router (StatefulShellRoute + nested routes) |
| Camera | camera plugin |
| Testing | flutter_test (unit, widget, integration flows) |
| Static Analysis | flutter analyze, dart analyze |

## Main Features

1. **Home Dashboard** — Brand header (ORQIS), greeting, new assessment hero card, quick stats, and recent assessments
2. **Camera Scan** — Multi-mode capture reticle with animated scanning laser, flashlight, and shutter controls
3. **Image Preview** — Quality review with status indicator, image validation feedback, and confirmation actions
4. **Analyzing** — Dual-ring animated progress indicator while assessment is processed
5. **Assessment Result** — Hero risk categorization card, analyzed area preview, detailed reasoning, next steps, and action options
6. **Assessment History** — Searchable timeline list with risk filter chips and detailed assessment cards
7. **Profile & Settings** — User profile overview, Personal Information, multi-language selector (English + Indian regional languages), ABHA ID management, and Privacy & Security controls

## Design Source of Truth

The **current approved Google Stitch project** ("CareScan Mobile Patient Portal") is the visual/UI source of truth.

## Source of Truth Hierarchy

| Priority | Source | Domain |
|---|---|---|
| 1 | Explicit user instruction | All |
| 2 | Current approved Stitch design | Visual / UI |
| 3 | Patient App PRD / confirmed requirements | Product / Functional |
| 4 | PROJECT.md | Project constraints and goals |
| 5 | REQUIREMENTS.md | Functional and non-functional requirements |
| 6 | ARCHITECTURE.md | Technical architecture |
| 7 | DESIGN.md | UI/UX implementation contract |
| 8 | DECISIONS.md | Durable architectural/product decisions |
| 9 | TASKS.md | Current implementation state |
| 10 | ISSUES.md | Known defects and blockers |
| 11 | Existing ORQIS code | Implementation state (not design authority) |
| 12 | Human-created AAS skills | Engineering guidance |
| 13 | Official external docs | Only when genuinely necessary |

## Current Project Status

| Item | Status |
|---|---|
| Project documentation | ✅ Complete |
| Flutter project initialized | ✅ Complete |
| Design system implemented | ✅ Complete |
| Screens implemented | ✅ Complete |
| Tests written & passing | ✅ Complete (58/58 tests green) |
| Build & Analyzer verified | ✅ Complete (0 analyze warnings) |
