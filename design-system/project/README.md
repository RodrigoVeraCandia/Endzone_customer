# Endzone Design System

## Overview

**Endzone** is a mobile-first operational PUDO (Pick-Up / Drop-Off) and last-mile delivery app for packages — built and maintained by **Altacrest Systems**. The app is used by warehouse and delivery operators to manage parcels: loading routes, moving packages between storage units, delivery dispatch lists, collect/pickup workflows, and inventory inspection.

The app is built with **Flutter** and supports both **iOS and Android**, with a responsive layout that adapts between phone and tablet form factors. It supports multiple languages (English, Spanish, French via l10n).

### Products / Surfaces
| Surface | Description |
|---|---|
| **Mobile App (Kiosk/Pro)** | Primary operational interface. Two modes: "Kiosk" (multi-account, grid-menu operations) and "Pro" (simplified list menus). |
| **3WMS Web Manager** | A linked web management dashboard (external, accessed via in-app link). |

### Sources
- **Codebase:** `Mobile-app-Endzone/` (Flutter project, attached via File System Access)
- **Theme definition:** `Mobile-app-Endzone/lib/theme.dart`
- **Color/spacing constants:** `Mobile-app-Endzone/lib/constants/constants.dart`
- No Figma link was provided.

---

## CONTENT FUNDAMENTALS

### Tone & Voice
- **Operational, direct, imperative.** Labels are short action verbs: *Load*, *Move*, *Collect*, *Deliver*, *Inspect*, *Return*.
- **Professional and neutral** — no casual language, no puns or wit. This is a tool for warehouse/delivery workers.
- **Bilingual:** English is primary; Spanish strings appear frequently in comments, snackbar messages, and disabled-feature notices (e.g. `"Esta funcionalidad está deshabilitada"`). Full l10n via ARB files.
- **No emoji.** Never. The app uses Material Icons and custom PNG icons instead.
- **Sentence case** for body text; **Title Case** for section headers and screen titles.
- **First person avoided** — UI addresses the system state, not the user ("Overdue", "Unfulfilled", not "You have overdue items").
- **Concise labels** — field labels like `Ref:`, `Slot:`, `Ship by:`, `Customer:` use colon-suffix style.
- **Confirmation dialogs** use plain verbs: *Yes / No*, *Save / Cancel*, not "Got it" or "Sure!".

### Examples
- Screen titles: `Parcel Management`, `Collect`, `Load List`, `Move`
- Snackbar alerts: `"Are you sure confirm?"`, `"Esta funcionalidad está deshabilitada"`
- Status badges: `Overdue`, `Unfulfilled`, `Pending`
- Button labels: `Next`, `Login`, `Save`, `Cancel`, `Logout`
- Copyright footer: `© Altacrest Systems — All rights reserved`

---

## VISUAL FOUNDATIONS

### Color System
- **Primary:** `#1E4A8A` (deep navy blue) — AppBars, primary actions, key identifiers
- **Brand Primary (legacy):** `#123368` — Used in many widgets as `pkPrimaryColor`
- **Sky / Primary Light:** `#DDE8FF` — Chip backgrounds, light tint surfaces
- **Secondary:** `#1B9AAA` (teal) — Bin/storage icons, secondary chips
- **Tertiary:** `#7C3AED` (purple) — Rarely used accent
- **Orange:** `#E58A3B` — Overdue warnings, caution states
- **Red:** `#BA1A1A` — Error, destructive actions (Logout)
- **Green:** `#2E7D32` / Active Green: `#1E9A68` — Success, active states
- **Blue:** `#0077FF` — SKU/catalog accents
- **Background (light):** `#F7F8FC` — Main scaffold surface
- **Black:** `#0F1115`
- **Grey text:** `#6C7280` (medium), `#98A1B4` (light), `#5D6371` (descriptions)

### Gradient System
The signature brand gradient runs **top-to-bottom** from deep navy:
- `#0F1D3A` → `#123368` → `#274381`
Used on: AppBar flexibleSpace, login screen corner decoration, primary buttons (horizontal variant).

### Typography
- **All text:** Poppins exclusively (Regular, Medium, SemiBold, Bold) — used for all display, body, labels, and titles
- **Base font size:** 14px (phone), 19px (tablet)
- **Title font size:** 22px (phone), 27px (tablet)
- **AppBar title:** Poppins SemiBold 20px, white
- **Letter spacing:** Display: -0.5 to -0.25; Labels: +0.1

### Spacing & Layout
- **Default radius:** 16px (buttons, inputs, list tiles)
- **Large radius:** 24px (cards, dialogs, bottom sheets)
- **Chip radius:** 28px (fully rounded)
- **Status badge radius:** 6px (tight, badge-like)
- **Default padding:** 20px
- **Container padding:** 10px v / 10px h (phone); 20px v / 70px h (tablet)
- **Button height:** 48px standard
- **Icon size:** 22px (phone), 32px (tablet)
- **Grid:** 3-column for menu items (childAspectRatio ~1:1.35–1.41)

### Cards
- Color: `surfaceContainer` (light) / `surfaceContainerLow` (dark)
- Elevation: 1.5–3
- Border radius: 24px (large radius)
- Margin: 8px vertical
- No border, no shadow ring — elevation only
- Internal divider between header and body: 1px `outlineVariant`

### Buttons
- **Filled (Primary):** Horizontal gradient `#0F1D3A → #123368`, white text, 16px radius, 48px tall, FontWeight.w600
- **Elevated:** `primaryContainer` bg, `onPrimaryContainer` text
- **Outlined:** 1.5px primary border, transparent bg, pressed state adds 8% primary tint
- **Text:** Primary color, no border
- **Disabled:** `surfaceContainerHigh` bg, 38% opacity text

### Inputs / Text Fields
- Filled style: `surfaceContainerHigh` background
- Border: `outlineVariant` at rest; 2px primary on focus; 2px error on error
- Radius: 16px
- Padding: 16px all sides

### Status / Badges
- Bordered style only (no fill): 1.5px colored border, 6px radius
- Colors: orange (overdue), primary (unfulfilled), green (completed), red (error)
- Icon + label side-by-side

### Backgrounds
- No background images or textures
- Dark gradient only for AppBar and login accent shape
- Light surfaces use `#F7F8FC` scaffold
- Dark mode uses Material3 dark surface tokens

### Animation & Interaction
- No custom animations defined; uses Flutter Material3 defaults
- Splash/ripple on `InkWell` taps
- `LoadingScreen` overlay with a GIF spinner (`loading.gif`) for async ops
- Snackbar (floating): inverse surface background, `inversePrimary` action text

### Elevation / Shadow
- Cards: 1.5 elevation (subtle)
- Dialogs/sheets: standard Material3 elevation
- No custom box-shadow or drop-shadow CSS equivalents
- AppBar: `scrolledUnderElevation: 0` (flat, no shadow on scroll)

### Imagery
- No lifestyle photography or hero images
- Custom operational PNGs: flat-style illustrated icons (parcel, slot, barcode, ship, etc.)
- Icons are full-color PNGs on transparent backgrounds
- Logos: `endzone_full.png` (stacked), `endzone_horizontal.png` (wide), `endzone_icon.png` (mark only)

### Corner Radii Summary
| Element | Radius |
|---|---|
| Button / Input / ListTile | 16px |
| Card / Dialog / Bottom Sheet | 24px |
| Chip | 28px (full pill) |
| Drawer | 20px top-right + bottom-right only |
| Status Badge | 6px |
| FAB | 16px |

---

## ICONOGRAPHY

### Approach
- **No icon font.** Icons come from three sources:
  1. **Material Icons** (Flutter built-in) — navigation, common UI actions
  2. **Material Symbols** (`material_symbols_icons` package) — richer outlined icons (e.g. `Symbols.shopping_bag`, `Symbols.pending_actions_rounded`, `Symbols.calendar_clock`)
  3. **Custom PNG icons** — operational domain icons (parcel, slot, barcode, ship) stored in `assets/new-icons/` and `assets/img-icons/`

- **No emoji.** Never.
- Icon size: 22px (phone), 32px (tablet), 18px for inline content icons
- Icon color: `onSurfaceVariant` (default), `primary` for branded actions, `red` for destructive

### Custom PNG Icons (copied to `assets/new-icons/`)
| File | Usage |
|---|---|
| `parcel-management-full.png` | Parcel Management menu item |
| `parcel_load_icon.png` | Load parcel action |
| `parcel_move_icon.png` | Move parcel action |
| `parcel-loadlist-full.png` | Delivery list action |
| `collect-full.png` | Collect/pickup action |
| `return-full.png` | Return flow |
| `inspection-full.png` | Inspection flow |
| `inventory-full.png` | Inventory flow |
| `external_load_v3.png` | External load action |
| `insights.png` | Catalog Builder / insights |
| `scan_tracking.png` | Scan tracking number |
| `empty_data.png` / `empty_data2.png` | Empty state illustrations |
| `check_circle.png` | Success / completed state |
| `image-lpn.png` | LPN (License Plate Number) |
| `image-slot.png` | Storage slot |

### Logo Files (copied to `assets/img/`)
| File | Usage |
|---|---|
| `endzone_full.png` | Stacked logo (icon + wordmark), used on login screen |
| `endzone_full_new.png` | Updated stacked logo variant |
| `endzone_horizontal.png` | Horizontal logo (white, for dark AppBar/drawer footer) |
| `endzone_horizontal_new.png` | Updated horizontal variant |
| `endzone_icon.png` | Icon mark only |
| `endzone_icon_new.png` | Updated icon mark |

---

## FILE INDEX

```
README.md                        ← This file
SKILL.md                         ← Agent skill descriptor
colors_and_type.css              ← CSS custom properties (colors, type, spacing)
fonts/                           ← Poppins TTF files (Comfortaa retained for reference)
assets/
  img/                           ← Logos and brand imagery
  new-icons/                     ← Custom operational PNG icons
  img-icons/                     ← Additional icon PNGs
preview/
  colors-brand.html              ← Brand / primary color swatches
  colors-semantic.html           ← Semantic color tokens
  colors-status.html             ← Status / badge colors
  type-display.html              ← Display typography (Poppins)
  type-body.html                 ← Body typography (Poppins)
  type-scale.html                ← Full type scale
  spacing-tokens.html            ← Radius + spacing tokens
  shadows-elevation.html         ← Elevation / card styles
  components-buttons.html        ← Button variants
  components-inputs.html         ← Text inputs
  components-chips.html          ← Chips and status badges
  components-cards.html          ← Card patterns
  brand-logos.html               ← Logo showcase
  brand-icons.html               ← Custom icon set
ui_kits/
  mobile-app/
    README.md                    ← UI kit notes
    index.html                   ← Interactive mobile app prototype
    AppBar.jsx                   ← AppBar component
    BottomNav.jsx                ← (not used — drawer nav)
    Drawer.jsx                   ← Side drawer
    HomeScreen.jsx               ← Home / menu grid
    LoginScreen.jsx              ← Login screen
    ParcelCard.jsx               ← Parcel / order card
    PickUpCard.jsx               ← Pickup/collect card
    ParcelManagement.jsx         ← Parcel management screen
    CollectScreen.jsx            ← Collect/delivery screen
```
