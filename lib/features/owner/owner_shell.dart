import 'package:flutter/material.dart';
import '../../core/state/elyra_models.dart';
import '../../core/state/elyra_scope.dart';
import '../../core/theme/elyra_plan.dart';
import '../../core/theme/elyra_tokens.dart';
import '../../core/utils/formatters.dart';
import '../../shared/widgets/elyra_ambient_header.dart';
import '../../shared/widgets/elyra_brand_mark.dart';
import '../../shared/widgets/elyra_buttons.dart';
import '../../shared/widgets/elyra_cards.dart';
import '../../shared/widgets/elyra_icons.dart';
import '../../shared/widgets/elyra_responsive.dart';
import '../upgrade/upgrade_plan_screen.dart';
import 'home/owner_home_screen.dart';
import 'more/attendance_admin_screen.dart';
import 'more/help_backup_screen.dart';
import 'more/more_screen.dart';
import 'more/outlets_screen.dart';
import 'more/payment_methods_screen.dart';
import 'more/printers_devices_screen.dart';
import 'more/settings_screen.dart';
import 'more/staff_list_screen.dart';
import 'more/subscription_history_screen.dart';
import 'more/taxes_discounts_screen.dart';
import 'orders/orders_screen.dart';
import 'products/outlet_picker_sheet.dart';
import 'products/product_form_screen.dart';
import 'products/products_screen.dart';
import 'reports/reports_screen.dart';

class OwnerShell extends StatefulWidget {
  const OwnerShell({super.key});

  @override
  State<OwnerShell> createState() => _OwnerShellState();
}

class _OwnerShellState extends State<OwnerShell> {
  int _index = 0;

  void _navigate(int i) => setState(() => _index = i);

  void _openWideSubPage(Widget page) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final isWide = ElyraBreakpoints.isWide(context);

    final pages = [
      OwnerHomeScreen(onNavigateTab: _navigate),
      const ProductsScreen(),
      const OrdersScreen(),
      const ReportsScreen(),
      const MoreScreen(),
    ];

    if (isWide) {
      return Scaffold(
        backgroundColor: ElyraColors.bg,
        body: Row(
          children: [
            _OwnerSidebar(
              selectedIndex: _index,
              onSelectTab: _navigate,
              onOpenPage: _openWideSubPage,
            ),
            Expanded(
              child: Column(
                children: [
                  _OwnerWideTopBar(
                    selectedIndex: _index,
                    onAddProduct: () => _openWideSubPage(
                      const ProductFormScreen(),
                    ),
                    onUpgrade: () => _openWideSubPage(
                      const UpgradePlanScreen(),
                    ),
                  ),
                  Expanded(
                    child: IndexedStack(index: _index, children: pages),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      body: ElyraAmbientBackdrop(
        plan: plan,
        child: IndexedStack(index: _index, children: pages),
      ),
      bottomNavigationBar: ElyraBottomNavBar(
        selectedIndex: _index,
        labels: const ['Home', 'Products', 'Orders', 'Reports', 'More'],
        accent: plan.navActiveFill,
        onSelect: _navigate,
      ),
    );
  }
}

class _OwnerWideTopBar extends StatelessWidget {
  final int selectedIndex;
  final VoidCallback onAddProduct;
  final VoidCallback onUpgrade;

  const _OwnerWideTopBar({
    required this.selectedIndex,
    required this.onAddProduct,
    required this.onUpgrade,
  });

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final titles = [
      ('Main · Owner Dashboard', 'Good morning, ${store.ownerName.split(' ').first}'),
      ('Catalog & Recipes', 'Products & Inventory'),
      ('Sales History', 'Orders'),
      ('Analytics', 'Reports & Insights'),
      ('Workspace', 'More & Settings'),
    ];
    final current = titles[selectedIndex];

    return Container(
      height: 76,
      padding: const EdgeInsets.symmetric(horizontal: 28),
      decoration: const BoxDecoration(
        color: ElyraColors.surface,
        border: Border(bottom: BorderSide(color: ElyraColors.borderSoft)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  current.$1,
                  style: ElyraText.body(
                    size: 11.5,
                    color: ElyraColors.textMuted,
                  ),
                ),
                Text(current.$2, style: ElyraText.h2(size: 22)),
              ],
            ),
          ),
          if (ElyraBreakpoints.isDesktop(context))
            SizedBox(
              width: 240,
              height: 40,
              child: TextField(
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search_rounded, size: 18),
                  hintText: 'Search anything in Elyra POS..',
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(ElyraRadii.pill),
                    borderSide: const BorderSide(color: ElyraColors.border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(ElyraRadii.pill),
                    borderSide: const BorderSide(color: ElyraColors.border),
                  ),
                ),
              ),
            ),
          const SizedBox(width: 12),
          InkWell(
            borderRadius: BorderRadius.circular(ElyraRadii.pill),
            onTap: onUpgrade,
            child: ElyraPill(
              label: plan.displayName,
              bg: plan.accentSoft,
              fg: plan.accentText,
              fontSize: 12,
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            ),
          ),
          const SizedBox(width: 10),
          ElyraPrimaryButton.plan(
            plan: plan,
            label: '+ Add Product',
            height: 40,
            fullWidth: false,
            onPressed: onAddProduct,
          ),
        ],
      ),
    );
  }
}

class _OwnerSidebar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelectTab;
  final ValueChanged<Widget> onOpenPage;

  const _OwnerSidebar({
    required this.selectedIndex,
    required this.onSelectTab,
    required this.onOpenPage,
  });

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final width = ElyraBreakpoints.isDesktop(context) ? 248.0 : 220.0;

    return Container(
      width: width,
      decoration: const BoxDecoration(
        color: ElyraColors.surface,
        border: Border(right: BorderSide(color: ElyraColors.borderSoft)),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Brand header
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 14),
              child: Row(
                children: [
                  ElyraBrandMark(
                    size: 38,
                    radius: 11,
                    background: ElyraColors.dark,
                    letterColor: plan.accentOnDark,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Elyra POS', style: ElyraText.brand(size: 18)),
                        Text(
                          '${plan.shortLabel} Plan',
                          style: ElyraText.body(
                            size: 11,
                            weight: FontWeight.w700,
                            color: plan.accentText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Outlet selector pill
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: ElyraCard(
                onTap: () => showOutletPickerDrawer(context),
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                color: ElyraColors.surfaceMuted,
                radius: ElyraRadii.md,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${store.currentOutlet.name.split('·').first.trim()} · ${store.plan.supportsMultiOutlet ? store.outlets.length : 1}/${plan.maxOutlets}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: ElyraText.h3(size: 12.5),
                      ),
                    ),
                    const Icon(Icons.keyboard_arrow_down_rounded, size: 18),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children: [
                  _SideLabel('MAIN'),
                  _SideItem(
                    icon: Icons.home_rounded,
                    label: 'Home',
                    selected: selectedIndex == 0,
                    plan: plan,
                    onTap: () => onSelectTab(0),
                  ),
                  _SideItem(
                    icon: Icons.inventory_2_outlined,
                    label: 'Products & Inventory',
                    selected: selectedIndex == 1,
                    plan: plan,
                    onTap: () => onSelectTab(1),
                  ),
                  _SideItem(
                    icon: Icons.receipt_long_outlined,
                    label: 'Orders',
                    selected: selectedIndex == 2,
                    plan: plan,
                    onTap: () => onSelectTab(2),
                  ),
                  _SideItem(
                    icon: Icons.bar_chart_outlined,
                    label: 'Reports',
                    selected: selectedIndex == 3,
                    plan: plan,
                    onTap: () => onSelectTab(3),
                  ),
                  const SizedBox(height: 12),
                  _SideLabel('OPERATIONAL'),
                  _SideItem(
                    icon: Icons.storefront_outlined,
                    label: 'Outlets & Counters',
                    plan: plan,
                    dotColor: ElyraColors.amber,
                    onTap: () => onOpenPage(const OutletsScreen()),
                  ),
                  _SideItem(
                    icon: Icons.groups_outlined,
                    label: 'Staff & Roles',
                    plan: plan,
                    dotColor: ElyraColors.plum,
                    onTap: () => onOpenPage(const StaffListScreen()),
                  ),
                  _SideItem(
                    icon: Icons.event_available_outlined,
                    label: 'Staff Attendance',
                    plan: plan,
                    requiredPlan:
                        plan.supportsAttendance ? null : ElyraPlan.pro,
                    dotColor: ElyraColors.teal,
                    onTap: () => onOpenPage(const AttendanceAdminScreen()),
                  ),
                  _SideItem(
                    icon: Icons.print_outlined,
                    label: 'Printers & Devices',
                    plan: plan,
                    dotColor: ElyraColors.teal,
                    onTap: () => onOpenPage(const PrintersDevicesScreen()),
                  ),
                  const SizedBox(height: 12),
                  _SideLabel('PAYMENT & SETTINGS'),
                  _SideItem(
                    icon: Icons.credit_card_outlined,
                    label: 'Payment Methods',
                    plan: plan,
                    onTap: () => onOpenPage(const PaymentMethodsScreen()),
                  ),
                  _SideItem(
                    icon: Icons.percent_rounded,
                    label: 'Taxes & Discounts',
                    plan: plan,
                    requiredPlan: plan.supportsTaxesDiscounts
                        ? null
                        : ElyraPlan.standard,
                    onTap: () => onOpenPage(const TaxesDiscountsScreen()),
                  ),
                  _SideItem(
                    icon: Icons.help_outline_rounded,
                    label: 'Help & Backup',
                    plan: plan,
                    onTap: () => onOpenPage(const HelpBackupScreen()),
                  ),
                  _SideItem(
                    icon: Icons.settings_outlined,
                    label: 'Settings',
                    plan: plan,
                    onTap: () => onOpenPage(const SettingsScreen()),
                  ),
                  _SideItem(
                    icon: Icons.history_rounded,
                    label: 'Subscription History',
                    plan: plan,
                    onTap: () => onOpenPage(const SubscriptionHistoryScreen()),
                  ),
                ],
              ),
            ),
            if (plan != ElyraPlan.pro)
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
                child: ElyraCard(
                  padding: const EdgeInsets.all(14),
                  color: ElyraColors.plumSoft,
                  borderColor: ElyraColors.plum.withValues(alpha: 0.35),
                  radius: ElyraRadii.lg,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Upgrade to Elyra Pro',
                        style: ElyraText.h3(
                          size: 13,
                          color: ElyraColors.plum,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Unlock Absensi & 6 outlets',
                        style: ElyraText.body(
                          size: 11,
                          color: ElyraColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ElyraPrimaryButton(
                        label: 'View Plans',
                        bg: ElyraColors.plum,
                        fg: Colors.white,
                        height: 36,
                        onPressed: () =>
                            onOpenPage(const UpgradePlanScreen()),
                      ),
                    ],
                  ),
                ),
              ),
            // User card + Staff mode switch
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 14),
              child: ElyraCard(
                onTap: () => store.setMode(AppMode.staff),
                padding: const EdgeInsets.all(10),
                color: ElyraColors.surfaceMuted,
                radius: ElyraRadii.md,
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 17,
                      backgroundColor: plan.accentSoft,
                      child: Text(
                        initialsOf(store.ownerName),
                        style: ElyraText.h3(
                          size: 12,
                          color: plan.accentText,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            store.ownerName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: ElyraText.h3(size: 12.5),
                          ),
                          Text(
                            'Switch to Staff POS',
                            style: ElyraText.body(
                              size: 10.5,
                              color: plan.accentText,
                              weight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.swap_horiz_rounded, size: 17),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SideLabel extends StatelessWidget {
  final String text;

  const _SideLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 6, 10, 4),
      child: Text(text, style: ElyraText.label(size: 10)),
    );
  }
}

class _SideItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final ElyraPlan plan;
  final bool selected;
  final ElyraPlan? requiredPlan;
  final Color? dotColor;
  final VoidCallback onTap;

  const _SideItem({
    required this.icon,
    required this.label,
    required this.plan,
    this.selected = false,
    this.requiredPlan,
    this.dotColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final locked = requiredPlan != null;
    return Opacity(
      opacity: locked ? 0.56 : 1.0,
      child: Material(
        color: selected ? plan.accentSoft : Colors.transparent,
        borderRadius: BorderRadius.circular(ElyraRadii.md),
        child: InkWell(
          borderRadius: BorderRadius.circular(ElyraRadii.md),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: 18,
                  color: selected
                      ? plan.accentText
                      : (dotColor ?? ElyraColors.textSecondary),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: ElyraText.body(
                      size: 12.5,
                      weight: selected ? FontWeight.w700 : FontWeight.w500,
                      color: ElyraColors.textPrimary,
                    ),
                  ),
                ),
                if (locked)
                  ElyraPlanBadge(
                    requiredPlan: requiredPlan!,
                    compact: true,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
