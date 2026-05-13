# Endzone Mobile App — UI Kit

## Overview
High-fidelity, interactive click-through prototype of the Endzone mobile app (Flutter/iOS/Android). Recreated from the Flutter codebase in React + HTML.

## Design Width
393px × 852px (iPhone 15 Pro form factor), rendered inside a phone shell bezel.

## Screens
| Screen | File | Notes |
|---|---|---|
| **Login** | `LoginScreen.jsx` | Gradient corner accent, subdomain field, Next button |
| **Home** | `HomeScreen.jsx` | 3-col activity grid with custom PNG icons, drawer trigger |
| **Drawer** | `HomeScreen.jsx` | Side nav, user profile, logout, dark footer with logo |
| **Parcel Management** | `ParcelCard.jsx` | Sub-menu grid: Load, Move, Delivery |
| **Delivery** | `index.html` | List of `ParcelCard` components with all data rows |
| **Collect** | `CollectScreen.jsx` | Search, tabs (Pending/History), `PickUpCard` list, FAB |
| **Settings** | `index.html` | ListTile settings rows |

## Components
| Component | File |
|---|---|
| `AppBar` | `Primitives.jsx` |
| `PrimaryButton` | `Primitives.jsx` |
| `Chip` | `Primitives.jsx` |
| `StatusBadge` | `Primitives.jsx` |
| `TextField` | `Primitives.jsx` |
| `ListTile` | `Primitives.jsx` |
| `Divider` | `Primitives.jsx` |
| `EmptyState` | `Primitives.jsx` |
| `LoadingOverlay` | `Primitives.jsx` |
| `DrawerMenu` | `HomeScreen.jsx` |
| `HomeScreen` | `HomeScreen.jsx` |
| `ParcelCard` | `ParcelCard.jsx` |
| `ParcelManagementScreen` | `ParcelCard.jsx` |
| `PickUpCard` | `CollectScreen.jsx` |
| `CollectScreen` | `CollectScreen.jsx` |

## Usage
Open `index.html` in a browser. Use the pill navigation at the top to jump between screens, or interact with the prototype directly (tap Home activities, open the drawer, scroll card lists).

## Source
Built from `Mobile-app-Endzone/` Flutter codebase — `lib/theme.dart`, `lib/constants/constants.dart`, `lib/pages/`, `lib/widgets/`.
