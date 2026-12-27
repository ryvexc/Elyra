# Graph Report - elyra_pos_v1  (2026-12-27)

## Corpus Check
- 149 files · ~56,536 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 62 file(s) not represented in the graph (top: .otf 10, .xcconfig 8, (none) 7)
- WARNING: 62 of 211 files seen (29%) have no supported extractor and are missing from this graph entirely. It may look complete while representing only part of the codebase.

## Summary
- 1496 nodes · 2346 edges · 77 communities (64 shown, 13 thin omitted)
- Extraction: 97% EXTRACTED · 3% INFERRED · 0% AMBIGUOUS · INFERRED: 74 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Community Hubs (Navigation)
- Application State Store
- Domain Data Models
- Custom Icon Widgets
- Color & Design Tokens
- Desktop CMake & Web Config
- Design Spec & FigCraft Rules
- Owner & Staff UI Views
- Shared Card & AppBar Widgets
- Owner Management Screens
- Apple Runner & Tests
- Owner Navigation Shell
- Staff Profile & Win32 Utils
- Owner Home Dashboard
- Widget & Visual Tests
- Brand Mark & FigCraft Vectors
- Linux GTK Runner
- Subscription Plan Palette
- Shared Action Buttons
- Owner Settings Stateful Screens
- Package & Asset Manifest
- Staff Cash Confirmation
- Login Screen Layout
- Merchant Registration Flow
- Product Form Screen
- Shift Summary & Account Drawer
- Sales Reports Screen
- Responsive Layout Helpers
- QRIS & Card Setup Screens
- Staff Navigation Shell
- Staff Attendance Camera
- Staff Checkout Screen
- QRIS & Card Confirm Flows
- Payment Methods Screen
- Ambient Header Scaffold
- Animated Splash Screen
- Staff Form Screen
- Root App & Routing
- Elyra Pro Mascot Asset
- Elyra Standard Mascot Asset
- Products Catalog Screen
- Orders List Screen
- Staff PIN Keypad
- Win32 Window Lifecycle
- Win32 DPI & DWM Styling
- Upgrade Plan Screen
- QRIS Payment Graphic Asset
- Order Detail & Settings
- Inherited Store Scope
- Payment Success Receipt
- Web PWA Manifest
- Elyra Lite Mascot Asset
- Staff Selfie Portrait Asset
- Windows Flutter Window Host
- Outlet Detail Screen
- Forgot Password Screen
- Plan Preference Sheet
- Windows Entry & Headers
- Win32 Message Types
- Windows Plugin Registrant
- Locked & Empty State Cards
- Vector Custom Painters
- Win32 Window Class Registrar
- Delete Confirm Drawer
- Material Theme Builder
- Currency & Initial Formatters
- Win32 Point Struct
- Win32 Size Struct
- Android MainActivity
- Flutter App Entrypoint
- iOS Launch Asset Docs
- Payment Method Enum
- Elyra Plan Enum

## God Nodes (most connected - your core abstractions)
1. `StatelessWidget` - 111 edges
2. `Win32Window` - 27 edges
3. `ElyraPlan` - 18 edges
4. `FlutterWindow` - 12 edges
5. `Windows WIN32 Runner Executable Build Target` - 10 edges
6. `Windows Flutter Assemble Target (flutter_assemble)` - 9 edges
7. `WindowClassRegistrar` - 8 edges
8. `Linux Flutter INTERFACE Library (flutter)` - 8 edges
9. `Linux Runner Executable Build Target` - 8 edges
10. `Windows Flutter INTERFACE Library (flutter)` - 8 edges

## Surprising Connections (you probably didn't know these)
- `Linux Executable Target (elyra_pos_v1)` --semantically_similar_to--> `Windows Executable Target (elyra_pos_v1)`  [INFERRED] [semantically similar]
  linux/CMakeLists.txt → windows/CMakeLists.txt
- `Linux Relocatable Bundle Install Layout` --semantically_similar_to--> `Windows In-Place Bundle Install Layout`  [INFERRED] [semantically similar]
  linux/CMakeLists.txt → windows/CMakeLists.txt
- `Linux Flutter Assemble Target (flutter_assemble)` --semantically_similar_to--> `Windows Flutter Assemble Target (flutter_assemble)`  [INFERRED] [semantically similar]
  linux/flutter/CMakeLists.txt → windows/flutter/CMakeLists.txt
- `Linux Executable Target (elyra_pos_v1)` --conceptually_related_to--> `Web App Entry Point (web/index.html)`  [INFERRED]
  linux/CMakeLists.txt → web/index.html
- `_CreateAccountDrawerBody` --inherits--> `StatelessWidget`  [EXTRACTED]
  lib/features/auth/create_account_drawer.dart → lib/shared/widgets/elyra_cards.dart

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Elyra Multi-Plan Accent, Mascot & Quota System** — design_spec_plan_standard, design_spec_plan_pro, design_spec_plan_lite, design_spec_img_elyra_std, design_spec_img_elyra_pro, design_spec_img_elyra_lite [EXTRACTED 1.00]
- **FigCraft Design Governance & Specification Triad** — agents_design_implementation_rules, figcraft_rules_strict_pixel_perfect, design_spec_specification [INFERRED 0.95]
- **Responsive Viewport Page Matrix (Mobile / Tablet / Desktop)** — design_spec_page_mobile, design_spec_page_tablet_standard, design_spec_page_tablet_pro, design_spec_page_tablet_lite, design_spec_page_desktop_standard, design_spec_page_desktop_pro, design_spec_page_desktop_lite [EXTRACTED 1.00]
- **Linux Desktop CMake Build Pipeline** — linux_cmakelists_project_runner, linux_cmakelists_binary_elyra_pos_v1, linux_flutter_cmakelists_flutter_library, linux_flutter_cmakelists_flutter_assemble, linux_runner_cmakelists_runner_executable, linux_cmakelists_bundle_install [EXTRACTED 1.00]
- **Windows Desktop CMake Build Pipeline** — windows_cmakelists_project_elyra_pos_v1, windows_cmakelists_binary_elyra_pos_v1, windows_flutter_cmakelists_flutter_library, windows_flutter_cmakelists_flutter_assemble, windows_flutter_cmakelists_wrapper_app, windows_runner_cmakelists_runner_executable, windows_cmakelists_bundle_install [EXTRACTED 1.00]
- **ElyraPOS v1 Multi-Platform Entrypoints** — linux_cmakelists_binary_elyra_pos_v1, windows_cmakelists_binary_elyra_pos_v1, web_index_document, ios_runner_assets_xcassets_launchimage_imageset_readme_launch_screen_assets [INFERRED 0.85]

## Communities (77 total, 13 thin omitted)

### Community 0 - "Application State Store"
Cohesion: 0.02
Nodes (87): addToCart, attendanceLogs, autoCloudBackup, cardEnabled, cart, cartItemCount, cartSubtotal, cartTotal (+79 more)

### Community 1 - "Domain Data Models"
Cohesion: 0.02
Nodes (80): active, address, amount, AppMode, AttendanceLog, body, CartItem, cashierName (+72 more)

### Community 2 - "Custom Icon Widgets"
Cohesion: 0.04
Nodes (61): AttendanceAdminScreen, HelpBackupScreen, OutletsScreen, PrintersDevicesScreen, SettingsScreen, StaffListScreen, TaxesDiscountsScreen, StatelessWidget (+53 more)

### Community 3 - "Color & Design Tokens"
Cohesion: 0.03
Nodes (57): amber, amberDeep, amberLight, amberSoft, amberText, amberTint, bg, body (+49 more)

### Community 4 - "Desktop CMake & Web Config"
Cohesion: 0.05
Nodes (55): GTK Application ID (com.example.elyra_pos_v1), Linux APPLY_STANDARD_SETTINGS (C++14, -Wall -Werror), Linux Executable Target (elyra_pos_v1), Linux Relocatable Bundle Install Layout, Linux Cross-Build Sysroot (FLUTTER_TARGET_PLATFORM_SYSROOT), Linux Generated Plugin Build Rules (flutter/generated_plugins.cmake), GTK+ 3.0 System Dependency (gtk+-3.0), Linux Native Assets Directory (native_assets/linux/) (+47 more)

### Community 5 - "Design Spec & FigCraft Rules"
Cohesion: 0.07
Nodes (39): Design Implementation Rules (AGENTS.md), FigCraft MCP Tools, Auth & Onboarding Screens, FigCraft MCP compare_design, document.json, elyra_icons.dart (Custom Vector & Geometric Iconography), figcraft.figcraft Archive, Academico Font (+31 more)

### Community 6 - "Owner & Staff UI Views"
Cohesion: 0.04
Nodes (34): _buildForm, _buildMobileHome, _buildWideDashboard, build, build, glyph, _MenuSep, _MorePlanLockBadge (+26 more)

### Community 7 - "Shared Card & AppBar Widgets"
Cohesion: 0.04
Nodes (41): actions, bg, borderColor, borderWidth, build, child, color, compact (+33 more)

### Community 8 - "Owner Management Screens"
Cohesion: 0.13
Nodes (16): build, createState, _filter, build, build, createState, _filter, build (+8 more)

### Community 9 - "Apple Runner & Tests"
Cohesion: 0.06
Nodes (13): Cocoa, Flutter, FlutterMacOS, Foundation, AppDelegate, SceneDelegate, RunnerTests, RegisterGeneratedPlugins() (+5 more)

### Community 10 - "Owner Navigation Shell"
Cohesion: 0.05
Nodes (23): build, createState, dotColor, icon, _index, label, _navigate, onAddProduct (+15 more)

### Community 11 - "Staff Profile & Win32 Utils"
Cohesion: 0.07
Nodes (14): _ActionRow, allowed, badge, build, label, onTap, _PermRow, _showSwitchCashier (+6 more)

### Community 12 - "Owner Home Dashboard"
Cohesion: 0.06
Nodes (32): amount, bars, build, child, color, _Dot, _HeroSalesCard, hidden (+24 more)

### Community 13 - "Widget & Visual Tests"
Cohesion: 0.08
Nodes (4): main, _loadRealFonts, _outDir, _saveShot

### Community 14 - "Brand Mark & FigCraft Vectors"
Cohesion: 0.07
Nodes (25): background, border, boxShadow, build, ElyraBrandMark, letterColor, radius, size (+17 more)

### Community 15 - "Linux GTK Runner"
Cohesion: 0.09
Nodes (14): fl_register_plugins(), main(), first_frame_cb(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line() (+6 more)

### Community 16 - "Subscription Plan Palette"
Cohesion: 0.07
Nodes (24): accent, accentOnDark, accentSoft, accentText, accentTint, ambientGlow, billingSubtitle, description (+16 more)

### Community 17 - "Shared Action Buttons"
Cohesion: 0.08
Nodes (24): bg, borderColor, build, _confirmed, createState, dark, _dragX, ElyraOutlineButton (+16 more)

### Community 18 - "Owner Settings Stateful Screens"
Cohesion: 0.11
Nodes (24): NotificationsScreen, _NotificationsScreenState, OutletDetailScreen, _OutletDetailScreenState, PaymentCardSetupScreen, _PaymentCardSetupScreenState, PaymentQrisSetupScreen, _PaymentQrisSetupScreenState (+16 more)

### Community 19 - "Package & Asset Manifest"
Cohesion: 0.09
Nodes (22): dependencies, flutter, description, dev_dependencies, flutter_lints, flutter_test, environment, sdk (+14 more)

### Community 20 - "Staff Cash Confirmation"
Cohesion: 0.10
Nodes (21): _BkRow, bold, breakdownBox, BreakdownRow, build, color, customerName, helperText (+13 more)

### Community 21 - "Login Screen Layout"
Cohesion: 0.10
Nodes (16): build, _buildMobileLayout, _buildWideLayout, createState, _DarkAmbientGlows, dispose, _emailCtrl, label (+8 more)

### Community 22 - "Merchant Registration Flow"
Cohesion: 0.10
Nodes (20): _addressCtrl, _agree, build, _buildStepOne, _buildStepThree, _buildStepTwo, _category, createState (+12 more)

### Community 23 - "Product Form Screen"
Cohesion: 0.11
Nodes (18): Product, build, _category, _confirmDelete, createState, dispose, initState, _isEditing (+10 more)

### Community 24 - "Shift Summary & Account Drawer"
Cohesion: 0.11
Nodes (14): build, _CreateAccountDrawerBody, showCreateAccountDrawer, bold, build, _CheckRow, createState, label (+6 more)

### Community 25 - "Sales Reports Screen"
Cohesion: 0.11
Nodes (18): accentColor, _BarSeg, build, color, createState, _DarkReportBars, dotColor, label (+10 more)

### Community 26 - "Responsive Layout Helpers"
Cohesion: 0.11
Nodes (14): build, child, desktop, ElyraBreakpoints, ElyraContentMaxWidth, elyraDesignBottom, elyraDesignTop, isDesktop (+6 more)

### Community 27 - "QRIS & Card Setup Screens"
Cohesion: 0.11
Nodes (15): _bank, build, createState, didChangeDependencies, dispose, _initialized, _midCtrl, _termCtrl (+7 more)

### Community 28 - "Staff Navigation Shell"
Cohesion: 0.12
Nodes (11): build, createState, _index, onLock, onSelect, outletName, plan, selectedIndex (+3 more)

### Community 29 - "Staff Attendance Camera"
Cohesion: 0.12
Nodes (16): _AbsRow, _CamControl, _captured, createState, _flashOn, icon, label, member (+8 more)

### Community 30 - "Staff Checkout Screen"
Cohesion: 0.12
Nodes (14): build, compact, createState, _customerCtrl, didChangeDependencies, dispose, _initialized, label (+6 more)

### Community 31 - "QRIS & Card Confirm Flows"
Cohesion: 0.13
Nodes (9): build, StaffConfirmCardScreen, build, _complete, createState, dispose, initState, _secondsLeft (+1 more)

### Community 32 - "Payment Methods Screen"
Cohesion: 0.12
Nodes (12): enabled, footerLeft, footerRight, icon, iconBg, iconFg, onTap, onToggle (+4 more)

### Community 33 - "Ambient Header Scaffold"
Cohesion: 0.12
Nodes (14): actions, body, bottomBar, build, child, colors, ElyraAmbientBackdrop, ElyraSubPageScaffold (+6 more)

### Community 34 - "Animated Splash Screen"
Cohesion: 0.14
Nodes (12): build, color, _controller, createState, dispose, _Dot, _GlowOrb, initState (+4 more)

### Community 35 - "Staff Form Screen"
Cohesion: 0.13
Nodes (13): StaffMember, _active, build, createState, dispose, initState, _isEditing, member (+5 more)

### Community 36 - "Root App & Routing"
Cohesion: 0.15
Nodes (7): build, createState, dispose, ElyraPosApp, _ElyraPosAppState, initState, store

### Community 37 - "Elyra Pro Mascot Asset"
Cohesion: 0.23
Nodes (11): White Serif Capital 'E' Brand Monogram on Smartphone Screen, Muted Plum, Cream, and Warm Peach Color Palette (Mauve/Plum/Burgundy Dominant, Darker Plum Accents, Cream/Ivory Blazer, Warm Tan/Peach Skin, Terracotta Lip, Pure White Teeth & 'E' Mark, Charcoal/Black Outlines), Tailored Cream/Off-White Lapelled Blazer Over Matching Cream Inner Top, Elyra Pro Subscription Tier Mascot Asset (ElyraPlan.pro, Multi-Outlet Suite, Brand Accent #7E4560), Flat 2D Editorial Vector Style (Consistent Charcoal/Black Line Art, Solid Color Fills, No Gradients, Minimal Shading, Curved Circular Bottom Crop), Deep Plum/Burgundy Hijab with Slightly Darker Matching Inner Underscarf, Elyra Pro Mascot Illustration (elyra_pro.png, 328x328 8-bit RGBA PNG, 103603 bytes), Asymmetric Muted Plum Organic Blob Backdrop with Floating Upper-Right Oval Accent (+3 more)

### Community 38 - "Elyra Standard Mascot Asset"
Cohesion: 0.26
Nodes (11): Amber-Yellow Bib Apron with Front Chest Pocket and Clipped Pen, elyra_std.png Standard Mascot Illustration, Warm Amber-Yellow, Dark Charcoal, Crisp White, and Warm Tan Palette, Bold White Serif Capital E Monogram on Smartphone Screen, 2D Flat Vector-Style Monoline Illustration with Minimal Cel Shading, Short Dark Tousled Hair and Round Black-Framed Eyeglasses, Smiling Bespectacled Merchant Bust Portrait, Asymmetrical Amber-Yellow Organic Blob and Upper-Right Floating Circle (+3 more)

### Community 39 - "Products Catalog Screen"
Cohesion: 0.17
Nodes (9): build, _category, createState, _OwnerProductRow, plan, product, ProductsScreen, _ProductsScreenState (+1 more)

### Community 40 - "Orders List Screen"
Cohesion: 0.17
Nodes (10): OrderStatus, PosOrder, build, createState, onTap, order, _OrderCard, OrdersScreen (+2 more)

### Community 41 - "Staff PIN Keypad"
Cohesion: 0.17
Nodes (11): _backspace, build, _clear, createState, _DarkCircleKey, label, onTap, _pin (+3 more)

### Community 42 - "Win32 Window Lifecycle"
Cohesion: 0.17
Nodes (6): Win32Window::Destroy(), Win32Window::GetClientArea(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 43 - "Win32 DPI & DWM Styling"
Cohesion: 0.21
Nodes (4): Win32Window::Show(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window()

### Community 44 - "Upgrade Plan Screen"
Cohesion: 0.17
Nodes (11): badge, build, _CompactPlanCard, ctaLabel, isCurrent, onSelect, plan, priceSuffix (+3 more)

### Community 45 - "QRIS Payment Graphic Asset"
Cohesion: 0.25
Nodes (10): Lower-Right Alignment Pattern (5x5 Concentric Square with Single Center Module), QRIS Elyra 1043 Payment QR Code PNG (Raw Square Graphic), ElyraPOS Payment UI Container Context (Supplies Quiet-Zone Padding, QRIS Branding, Merchant Label, and Amount), Three Corner Finder Patterns (7x7 Concentric Squares: Top-Left, Top-Right, Bottom-Left), ElyraPOS Merchant, Order, or Fixture Identifier 1043 (from Filename), Flat Borderless Unbranded Style (Crisp Square Modules, Minimal Outer Margin, No Card Frame or QRIS Overlay), High-Contrast Monochrome Palette (Solid Black Modules on White Background, No Color Accents or Gradients), Standard 2D QR Code Binary Matrix (No Embedded Logo or Text) (+2 more)

### Community 46 - "Order Detail & Settings"
Cohesion: 0.18
Nodes (7): build, build, label, order, OrderDetailScreen, _ReceiptRow, value

### Community 47 - "Inherited Store Scope"
Cohesion: 0.18
Nodes (5): elyra, ElyraContextX, ElyraScope, of, ElyraStore

### Community 48 - "Payment Success Receipt"
Cohesion: 0.18
Nodes (10): LastCompletedSale, boldLabel, build, l, labelColor, _Row, sale, StaffPaymentSuccessScreen (+2 more)

### Community 49 - "Web PWA Manifest"
Cohesion: 0.18
Nodes (10): background_color, description, display, icons, name, orientation, prefer_related_applications, short_name (+2 more)

### Community 50 - "Elyra Lite Mascot Asset"
Cohesion: 0.38
Nodes (9): Organic Teal Blob and Upper-Right Floating Circle Backdrop, White Serif 'E' Brand Emblem, Palette: Teal/Turquoise, Coral-Peach, Off-White Cream, Warm Skin Tan, Dark Charcoal, Elyra Lite Mobile-First POS Tier, Elyra Lite Illustration (elyra_lite.png), Tilted Teal Smartphone with Dark Bezel and Speaker Notch, Curled White Paper Receipt, Smiling Cashier/Staff Character (Teal Visor, Coral-Peach T-Shirt, Cream Apron) (+1 more)

### Community 51 - "Staff Selfie Portrait Asset"
Cohesion: 0.36
Nodes (8): staff_selfie.jpg (Stylized Barista Selfie Portrait), Smiling Male Barista Selfie Subject (Extended Right Arm, Short Parted Dark Hair, Warm Closed-Mouth Smile, Subtle Stubble), Cafe & Hospitality F&B Retail POS Domain Context, Blurred Coffee Shop Interior (Wood Counter, Espresso Machine with White Cups, Grinder, Milk Pitcher, Menu Boards, Seating, Potted Green Plants), Warm Earthy Coffee-Shop Palette (Wood Browns, Amber/Bronze Glow, Tan/Beige Apron, Charcoal/Black, Cream Walls, Muted Foliage Green, Warm Peach Skin Tones), Semi-Realistic 2D Line-Art Illustration Style (Clean Dark Outlines, Soft Painterly Cel Shading, Crisp Foreground, Blurred Bokeh Background, Vertical Portrait), Warm Cafe Lighting & Wood-Beam Ceiling (Exposed Beams, Black Track Spotlights, Copper Dome Pendants, Edison Bulb, Right-Side Window Daylight), Cafe Staff Uniform (Dark Charcoal Collared Polo Shirt with Two-Button Placket and Tan Canvas Apron with Buckle and Box-Stitched Seams)

### Community 52 - "Windows Flutter Window Host"
Cohesion: 0.20
Nodes (5): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, project_, Win32Window::OnDestroy()

### Community 53 - "Outlet Detail Screen"
Cohesion: 0.20
Nodes (9): Outlet, _addressCtrl, build, counterNumber, createState, dispose, initState, _nameCtrl (+1 more)

### Community 54 - "Forgot Password Screen"
Cohesion: 0.22
Nodes (7): build, createState, _ctrl, dispose, ForgotPasswordScreen, _ForgotPasswordScreenState, _sent

### Community 55 - "Plan Preference Sheet"
Cohesion: 0.20
Nodes (9): build, _MascotPlanCard, mascotSize, onTap, plan, _PreferenceDrawerBody, selected, showPreferenceDrawer (+1 more)

### Community 58 - "Windows Plugin Registrant"
Cohesion: 0.25
Nodes (3): RegisterPlugins(), FlutterWindow::OnCreate(), Win32Window::OnCreate()

### Community 59 - "Locked & Empty State Cards"
Cohesion: 0.22
Nodes (6): build, description, ElyraLockedFeatureCard, featureTitle, onUpgrade, requiredPlan

### Community 60 - "Vector Custom Painters"
Cohesion: 0.25
Nodes (7): _EllipticalRadialGlowPainter, _ElyraVectorPainter, _GlobePainter, _LockPainter, _NavIconPainter, _ProductArtPainter, _ProfilePainter

### Community 61 - "Win32 Window Class Registrar"
Cohesion: 0.25
Nodes (3): WindowClassRegistrar, class_registered_, instance_

### Community 64 - "Currency & Initial Formatters"
Cohesion: 0.50
Nodes (3): formatRp, formatRpCompact, initialsOf

### Community 65 - "Win32 Point Struct"
Cohesion: 0.50
Nodes (3): Point, x, y

### Community 66 - "Win32 Size Struct"
Cohesion: 0.50
Nodes (3): Size, height, width

### Community 69 - "iOS Launch Asset Docs"
Cohesion: 1.00
Nodes (3): Runner/Assets.xcassets Asset Catalog, Launch Screen Assets, iOS Xcode Workspace (ios/Runner.xcworkspace)

## Knowledge Gaps
- **751 isolated node(s):** `store`, `createState`, `initState`, `dispose`, `build` (+746 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 938 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **13 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Win32Window` connect `Win32 Window Lifecycle` to `Staff Profile & Win32 Utils`, `Win32 DPI & DWM Styling`, `Windows Flutter Window Host`, `Win32 Message Types`, `Windows Plugin Registrant`, `Win32 Point Struct`, `Win32 Size Struct`?**
  _High betweenness centrality (0.048) - this node is a cross-community bridge._
- **What connects `store`, `createState`, `initState` to the rest of the system?**
  _751 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Application State Store` be split into smaller, more focused modules?**
  _Cohesion score 0.021505376344086023 - nodes in this community are weakly interconnected._
- **Why does `StatelessWidget` connect `Custom Icon Widgets` to `Owner & Staff UI Views`, `Shared Card & AppBar Widgets`, `Owner Navigation Shell`, `Staff Profile & Win32 Utils`, `Owner Home Dashboard`, `Brand Mark & FigCraft Vectors`, `Shared Action Buttons`, `Staff Cash Confirmation`, `Login Screen Layout`, `Shift Summary & Account Drawer`, `Sales Reports Screen`, `Responsive Layout Helpers`, `Staff Navigation Shell`, `Staff Attendance Camera`, `Staff Checkout Screen`, `QRIS & Card Confirm Flows`, `Payment Methods Screen`, `Ambient Header Scaffold`, `Animated Splash Screen`, `Products Catalog Screen`, `Orders List Screen`, `Staff PIN Keypad`, `Upgrade Plan Screen`, `Order Detail & Settings`, `Payment Success Receipt`, `Plan Preference Sheet`, `Locked & Empty State Cards`?**
  _High betweenness centrality (0.031) - this node is a cross-community bridge._
- **Should `Domain Data Models` be split into smaller, more focused modules?**
  _Cohesion score 0.024390243902439025 - nodes in this community are weakly interconnected._
- **Why does `ElyraPlan` connect `Elyra Plan Enum` to `Application State Store`, `Custom Icon Widgets`, `Owner & Staff UI Views`, `Shared Card & AppBar Widgets`, `Owner Navigation Shell`, `Owner Home Dashboard`, `Subscription Plan Palette`, `Shared Action Buttons`, `Login Screen Layout`, `Staff Navigation Shell`, `Staff Attendance Camera`, `Staff Checkout Screen`, `Ambient Header Scaffold`, `Products Catalog Screen`, `Upgrade Plan Screen`, `Plan Preference Sheet`, `Locked & Empty State Cards`?**
  _High betweenness centrality (0.029) - this node is a cross-community bridge._
- **Should `Custom Icon Widgets` be split into smaller, more focused modules?**
  _Cohesion score 0.0445468509984639 - nodes in this community are weakly interconnected._