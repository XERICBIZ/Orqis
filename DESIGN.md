# ORQIS — Design System & UI/UX Contract

This document defines the UI/UX implementation contract for the **ORQIS** Patient Mobile Application.

**Visual source of truth**: The current approved Google Stitch project — "CareScan Mobile Patient Portal".

---

## 1. Stitch as Source of Truth

The Stitch design is the authoritative reference for:

- Screen layouts
- Component styling
- Color palette
- Typography (Public Sans scale)
- Spacing and sizing tokens
- Iconography
- Navigation patterns (Floating rounded navbar with centered FAB)
- State presentations (loading, error, empty)

---

## 2. Design Tokens

Design tokens are centralized in `lib/core/theme/` (`app_colors.dart`, `app_typography.dart`, `app_spacing.dart`, `app_shapes.dart`, `app_theme.dart`).

### 2.1 Colors

| Token | Purpose | Hex / Value |
|---|---|---|
| `primary` | Primary deep medical green | `#036459` |
| `primaryContainer` | Brand action teal | `#2D7D71` |
| `softCeladon` | Light container & chip background | `#E8F3F1` |
| `secondary` | Secondary brand tint | `#4C635E` |
| `surface` | Screen backgrounds | `#F9FAFB` |
| `surfaceContainerLowest` | Crisp card containers | `#FFFFFF` |
| `onSurface` | Charcoal primary typography | `#1A1C1E` |
| `onSurfaceVariant` | Slate secondary text | `#3F4946` |
| `outlineVariant` | Subtle border dividers | `#BEC9C5` |
| `error` | Warning & danger indicators | `#BA1A1A` |
| `primaryFixedDim` | Laser scan reticle accent | `#88D5C6` |

### 2.2 Typography (Public Sans)

- `displaySmall`: 36px, w400, line-height 44px
- `headlineLarge`: 32px, w600, line-height 40px
- `headlineMedium`: 28px, w600, line-height 36px
- `headlineSmall`: 24px, w700, line-height 32px
- `titleLarge`: 22px, w600, line-height 28px
- `titleMedium`: 16px, w600, line-height 24px
- `bodyLarge`: 16px, w400, line-height 24px
- `bodyMedium`: 14px, w400, line-height 20px
- `bodySmall`: 12px, w400, line-height 16px
- `labelLarge`: 14px, w600, line-height 20px
- `labelSmall`: 11px, w500, line-height 16px

### 2.3 Spacing

- `xs`: 4.0
- `sm`: 8.0
- `md`: 16.0
- `lg`: 24.0
- `xl`: 32.0
- `xxl`: 48.0
- `marginMobile`: 20.0
- `containerPadding`: 24.0

### 2.4 Shapes

- `radiusSm`: 4.0
- `radiusMd`: 8.0
- `radiusLg`: 16.0
- `radiusXl` / `cardRadius`: 24.0
- `radiusFull`: 999.0

---

## 3. Screen Structure

1. **Home Dashboard** (`/`):
   - Header with ORQIS logo, brand mark, tagline, notification indicator, and profile avatar
   - Greeting ("Good morning, Alex")
   - Squircle HeroCard with "Take a Photo" (52px white pill) & "Upload Image" (52px outlined pill)
   - Quick stats row & Recent Assessments list
2. **Camera Scan** (`/camera`):
   - Fullscreen camera preview with frosted top bar
   - 300x300 reticle guide with corner brackets and animated scanning laser
   - Multi-mode pills ("Document" / "QR Code")
   - Bottom shutter with 80x80 circle capture button, gallery, and camera flip
3. **Image Preview** (`/preview`):
   - Image card with "Looks good" green badge
   - "Image is clear" feedback card
   - 52px primary "Use This Image" and secondary "Retake" buttons
4. **Analyzing** (`/analyzing`):
   - Dual-ring concentric pulsing and rotating dashed circle indicator in brand teal
   - Headline and status description
5. **Assessment Result** (`/result`):
   - Hero risk card (96x96 circle status icon, bold risk level, details)
   - Analyzed area preview with status badge
   - "Why this result?" analytics card
   - "Next Steps" action card
   - Metadata timestamp and scan ID row
   - "Save to History" and "Discard" buttons
6. **Assessment History** (`/history`):
   - Search bar ("Search assessments...")
   - Filter chips ("All History", "Low Risk", "Moderate Risk", "High Risk")
   - Timeline cards with risk badges
7. **Profile & Settings** (`/profile`):
   - Alex Sharma profile header
   - Personal Information (`/profile/personal-info`)
   - Language selector modal (English, Hindi, Bengali, Telugu, Tamil, Marathi)
   - Privacy & Security (`/profile/privacy`)
   - ABHA ID (`/profile/abha-id`) with ABDM card and connected facilities
   - Notification toggle and Log Out modal
