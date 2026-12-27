# ElyraPOS Design System Specification (FigCraft Single Source of Truth)

## 1. Design Source & File Structure

- **Authoritative Source:** `figcraft.figcraft` (ZIP archive containing `document.json`, 23,895 nodes, 35 vector definitions, and original image bytes)
- **Active MCP Server:** `Figcraft_CLI_MCP_ATTACH_cecf8e86`
- **Pages in Project (7):**
  - Page `1` — `Main Pages - Mobile` (`402 × 874`, 111 top-level nodes)
  - Page `14179` — `Main Pages - Tablet` (`1194 × 834`, Standard)
  - Page `22184` — `Main Pages - Tablet (PRO)` (`1194 × 834`)
  - Page `24310` — `Main Pages - Tablet (LITE)` (`1194 × 834`)
  - Page `14180` — `Main Pages - Desktop` (`1440 × 900`, Standard)
  - Page `26436` — `Main Pages - Desktop (PRO)` (`1440 × 900`)
  - Page `29364` — `Main Pages - Desktop (LITE)` (`1440 × 900`)

---

## 2. Design Tokens (Extracted from `document.json`)

### 2.1 Surfaces & Neutrals
- **Canvas Background (`bg`):** `#F9F9F9`
- **Card / Sheet Surface (`surface`):** `#FFFFFF`
- **Input / Muted Pill Surface (`surfaceMuted`):** `#F5F5F7`
- **Segmented Track:** `#EFEFEF` / `#EFEFF2`
- **Input & Subtle Card Border (`border`):** `#E8E8EC` (`1px`)
- **Soft Hairline Divider (`divider`):** `#F2F2F5` / `#EAEAEF` (`1px`)
- **Dark Hero / Auth Canvas (`darkDeep`):** `#1B1C1F`
- **Dark Card / Navbar (`dark`):** `#202124`
- **Dark Tile / Emblem (`darkTile`):** `#2A2C30` / `#24262B` / `#323438`
- **Dark keypad key:** `#26282C`
- **Modal Dim Overlay:** `#000000` @ `0.42` (`Color(0x6B000000)`)
- **Sheet Handle:** `#BDBDBD` (`36 × 4`, `cr = 2`; dark camera drawer: `#4B5563`, `40 × 4`)

### 2.2 Text Hierarchy
- **Primary Ink:** `#111111`
- **Soft Dark Ink:** `#1A1A1A`
- **Form Field Label:** `#333333`
- **Body Muted / Subtitle:** `#595959` / `#555555`
- **Input Placeholder / Muted:** `#6E6E6E`
- **Dark-Surface Subtitle:** `#B0B3B8` / `#9CA3AF`

### 2.3 Plan Accents & Ambient Header Gradients

| Token | Elyra Standard | Elyra Pro | Elyra Lite |
|---|---|---|---|
| **Primary Accent** | `#FDB026` | `#7E4560` | `#1AB5A8` |
| **On Accent** | `#111111` | `#FFFFFF` | `#111111` |
| **Accent on Dark** | `#FDB026` | `#C988A6` / `#E6BACD` | `#4FD1C5` / `#1AB5A8` |
| **Accent Text** | `#9A3412` / `#9A6700` | `#7E4560` | `#0F766E` |
| **Soft Surface** | `#FFF4DC` | `#F5EDF1` | `#E7F8F6` |
| **Top Warm Wash (`402×130` linear `0.65,0 → 0.5,1`)** | `0.0: #FDE08B@0.439`, `0.55: #FCE8BC@0.188`, `1.0: #F9F9F9@0` | `0.0: #C89BB0@0.384`, `0.55: #E8C3DB@0.165`, `1.0: #F9F9F9@0` | `0.0: #9CE6DF@0.380`, `0.55: #C9F2ED@0.160`, `1.0: #F9F9F9@0` |
| **Top Right Glow (`x=240, y=-110, 240×200` radial)** | `0.0: #FD9707@0.867`, `0.45: #FDAF27@0.584`, `0.75: #FCD276@0.188`, `1.0: #F9F9F9@0` | `0.0: #7E4560@0.800`, `0.45: #9F5878@0.510`, `0.75: #D8B4C4@0.157`, `1.0: #F9F9F9@0` | `0.0: #1AB5A8@0.680`, `0.45: #4FD1C5@0.420`, `0.75: #B2EFEA@0.140`, `1.0: #F9F9F9@0` |
| **Quota (Outlets / Staff)** | `3` outlets / `12` staff | `6` outlets / `24` (unlimited) staff | `1` outlet / `2` staff |

### 2.4 Semantic & Danger Tokens
- **Danger Primary (Delete CTA / Destructive Text):** `#B91C1C` (alert dot/badge `#D93B3B` / `#EF4444`)
- **Danger Soft Fill:** `#FEE2E2`
- **Danger Card / Button Stroke:** `#FECACA` (`1px`)
- **Success / Active Fill & Text:** `#E7F8F6` / `#0F766E`

### 2.5 Corner Radii & Shadows
- **Cards:** `24px` (hero, form, plan status, outlet info, staff, danger zone) or `20px` (list rows, tasks, menu cards, drawer target item)
- **Inputs:** `16px` (Auth / Register `48–52px` tall) or `14px` (Sub-page form cards `42px` tall)
- **Bottom Sheets / Drawers:** `[40, 40, 0, 0]` (`Login Auth Sheet`: `[30, 30, 0, 0]`; `Staff Camera Sheet`: `[32, 32, 0, 0]`; `Bottom Navigation Bar`: `[24, 24, 0, 0]`)
- **Buttons:** Full pill (`height / 2`: `28px` for `56px` CTA, `26px` for `52px`, `25px` for `50px`, `24px` for `48px`)
- **Shadows:**
  - Card soft shadow: `offset(0, 4), blur 14, rgba(0,0,0, 0.063)`
  - Dark hero card / CTA: `offset(0, 6), blur 16, rgba(0,0,0, 0.102–0.12)`
  - Plan CTA glow: `offset(0, 6), blur 16, accent @ 0.25–0.31`
  - Bottom Nav: `offset(0, -4), blur 16, rgba(0,0,0, 0.071)`
  - Bottom Sheet: `offset(0, -6), blur 24, rgba(0,0,0, 0.125–0.14)`

---

## 3. Typography & Bundled Assets

### 3.1 Exact Fonts (`assets/fonts/`)
1. **`Academico`** (`Regular` 400, `Italic` 400, `Bold` 700, `BoldItalic` 700) — used exclusively for the serif `"E"` brand emblem, Wide Staff `"Elyra POS Register"` / Desktop `"Elyra POS"` brand lockup, and `Upgrade Plan` serif display titles.
2. **`Anthropic Sans Display`** (`AnthropicSansDisplay` in Flutter: `Light` 300, `Regular` 400, `Medium` 500, `Semibold` 600, `Bold` 700, `Extrabold` 800) — used for all UI headings, labels, numbers, and body copy.

### 3.2 Exact Embedded Image Assets (`assets/images/`, SHA-256 Verified Byte-Identical)
- `elyra_std.png` (`318×318`, `bd7f38ea...`) — Standard mascot & Standard Owner avatar
- `elyra_pro.png` (`328×328`, `f23dfd64...`) — Pro mascot & Pro Owner avatar
- `elyra_lite.png` (`324×324`, `6caabf55...`) — Lite mascot & Lite Owner avatar
- `qris_elyra_1043.png` (`372×372`, `6b6e916f...`) — QRIS matrix on Staff QRIS Process & Owner QRIS Setup
- `staff_selfie.jpg` (`864×1152`, `5d185e76...`) — Staff Absensi photo review, success, and Pro Attendance Admin avatars

### 3.3 Original Vector & Geometric Iconography
All 35 `VECTOR` paths in `document.json` (plus FigCraft's custom geometric `FRAME`/`RECTANGLE`/`ELLIPSE` icons such as Globe, Mail, Lock, Eye/Eye-slash, Bell, Profile circle, Storefront, Staff group, Calendar check, Printer, Credit Card, Percent badge, Help circle, Settings target, Pencil, Trash, Back/Forward arrows, Search magnifier, Filter bars, and Bottom Nav icons) are reproduced directly via custom Flutter painters in `lib/shared/widgets/elyra_icons.dart` without generic Material substitutions.

---

## 4. Screen Mapping (FigCraft Frame → Flutter Implementation)

### 4.1 Auth & Onboarding
- `Splash Screen` (`75`) → `lib/features/auth/splash_screen.dart`
- `Login Screen` (`7` Mobile, `32379` Tablet, `32463` Desktop) → `lib/features/auth/login_screen.dart`
- `Login Screen - Create Account Clicked` (`3`) → `lib/features/auth/create_account_drawer.dart`
- `Login Screen - Preference Clicked` (`80`, `1005`) → `lib/features/auth/preference_sheet.dart`
- `Login Screen - Staff PIN Clicked` (`1843` Mobile, `32420` Tablet, `32504` Desktop) → `lib/features/auth/staff_pin_screen.dart`
- `Login Screen - Forgot Password Clicked` (`1896`) → `lib/features/auth/forgot_password_screen.dart`
- `Register Screen` (`149` Step 1, `1924` Step 2, `1964` Step 3 — *without* `S3 Ready Summary Card`) → `lib/features/auth/register_screen.dart`

### 4.2 Merchant Owner Shell & Primary Tabs
- Responsive Shell (`19793` Tablet `88px` compact icon rail, `20374` Desktop `248px` full sidebar, Mobile bottom nav `cr=[24,24,0,0]`) → `lib/features/owner/owner_shell.dart`
- `Home` (`257` Std, `1242` Pro, `2994` Lite — *without* `Quick Actions Row`; `19793` Tablet, `20374` Desktop) → `lib/features/owner/home/owner_home_screen.dart`
- `Home - Notification Clicked` (`2102`, `2640`, `3628`) → `lib/features/owner/home/notifications_screen.dart`
- `Products` (`388`, `1372`, `3125`; `19938` Tablet, `20551` Desktop) → `lib/features/owner/products/products_screen.dart`
- `Orders - Select Outlet` (`4595`) → `lib/features/owner/products/outlet_picker_sheet.dart`
- `Products - Add / Edit / Delete Product` (`2145`, `4314`, `5831`) → `lib/features/owner/products/product_form_screen.dart`
- `Products - Ingredients / Delete Ingredient` (`5111`, `6041`) → `lib/features/owner/products/ingredients_screen.dart`
- `Orders` (`510`, `1494`, `3247`; `20083` Tablet, `20728` Desktop) → `lib/features/owner/orders/orders_screen.dart`
- `Orders - Order Card Clicked` (`2188`) → `lib/features/owner/orders/order_detail_screen.dart`
- `Reports` (`617`, `1601`, `3354`; `20228` Tablet, `20905` Desktop) → `lib/features/owner/reports/reports_screen.dart`
- `More` (`1086`, `1713`, `3466` — *without* `More Title`, `Profile Header Row` at `y=56`, `16px` gap to `Plan Status Card`, `20px`/`8px` section gaps, no extra dark switch card) → `lib/features/owner/more/more_screen.dart`

### 4.3 Merchant Owner Sub-Pages & Upgrade
- `More - Outlets Clicked` (`2228`, `2766`, `3754`; `14793` Tablet, `16597` Desktop) → `lib/features/owner/more/outlets_screen.dart`
- `More - Outlet Detail Clicked` (`34034`, `34171`, `34313`) & `More - Remove Outlet Clicked` (`34093`, `34233`, `34375`) → `lib/features/owner/more/outlet_detail_screen.dart`
- `More - Staff Clicked` (`2261`, `2799`, `3787`) → `lib/features/owner/more/staff_list_screen.dart`
- `More - Add / Edit / Remove Staff` (`5483`, `5621`, `6359`) → `lib/features/owner/more/staff_form_screen.dart`
- `More - Absensi & Absensi History - PRO PLAN` (`13724`, `13782`) → `lib/features/owner/more/attendance_admin_screen.dart`
- `More - Printers Clicked` (`2460`) → `lib/features/owner/more/printers_devices_screen.dart`
- `More - Payment Methods / QRIS / Card Setup` (`13286`, `13348`, `13396`) → `lib/features/owner/more/payment_methods_screen.dart`, `payment_qris_setup_screen.dart`, `payment_card_setup_screen.dart`
- `More - Taxes & Discounts Clicked` (`2504`, `3990`) → `lib/features/owner/more/taxes_discounts_screen.dart`
- `More - Help & Backup Clicked` (`2555`) → `lib/features/owner/more/help_backup_screen.dart`
- `More - Settings Clicked` (`2309`) → `lib/features/owner/more/settings_screen.dart`
- `More - Subscription History Clicked` (`4093`, `4173`, `4253`) → `lib/features/owner/more/subscription_history_screen.dart`
- `Upgrade Plan` (`14129`) → `lib/features/upgrade/upgrade_plan_screen.dart`

### 4.4 Staff Area
- Responsive Staff Shell (`12221` Mobile bottom nav, `21964` Tablet & `21722` Desktop dark top bar with text-only pills) → `lib/features/staff/staff_shell.dart`
- `Staff - Shift Open` (`12170`) & `Staff - POS Register` (`12221`, `21964`, `21722`) → `lib/features/staff/staff_pos_screen.dart`
- `Staff - Checkout & Payment` (`12295`, `33075`, `32882`) → `lib/features/staff/staff_checkout_screen.dart`
- `Staff - Payment Confirm - Cash` (`12629`, `33148`, `32955`) → `lib/features/staff/staff_confirm_cash_screen.dart`
- `Staff - Payment Confirm - Debit/Card` (`12683`, `33194`, `33001`) → `lib/features/staff/staff_confirm_card_screen.dart`
- `Staff - Payment QRIS Process` (`12582`, `33240`, `33047`) → `lib/features/staff/staff_qris_screen.dart`
- `Staff - Payment Success` (`12446`, `22122`, `21895`) → `lib/features/staff/staff_payment_success_screen.dart`
- `Staff - Orders Queue` (`12347`) → `lib/features/staff/staff_orders_queue_screen.dart`
- `Staff - Shift Summary` (`12477`, `22148`, `21921`) → `lib/features/staff/staff_shift_summary_screen.dart`
- `Staff - Absensi / Take Photo / Photo Review / Success` (`12848`, `12949`, `12992`, `13024`) → `lib/features/staff/staff_attendance_screen.dart`
- `Staff - Profile & Lock` (`12523`) → `lib/features/staff/staff_profile_screen.dart`

---

## 5. Visual Validation Protocol

1. Capture 1:1 viewport screenshots (`402×874` Mobile with iOS `48px` top safe area / `34px` bottom safe area matching FigCraft's device frame, plus `1194×834` Tablet and `1440×900` Desktop) with real `Academico` & `Anthropic Sans Display` fonts and precached original assets.
2. Run FigCraft MCP `compare_design` against corresponding FigCraft frame IDs to detect position offsets, color mismatches, or missing/extra layers.
3. Run `flutter analyze` and `flutter test` with zero warnings or failures, and verify on iOS Simulator.
