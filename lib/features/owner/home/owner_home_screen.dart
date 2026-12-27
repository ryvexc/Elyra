import 'package:flutter/material.dart';
import '../../../core/state/elyra_models.dart';
import '../../../core/state/elyra_scope.dart';
import '../../../core/theme/elyra_plan.dart';
import '../../../core/theme/elyra_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/elyra_buttons.dart';
import '../../../shared/widgets/elyra_cards.dart';
import '../../../shared/widgets/elyra_figcraft_vectors.dart';
import '../../../shared/widgets/elyra_icons.dart';
import '../../../shared/widgets/elyra_responsive.dart';
import '../more/subscription_history_screen.dart';
import '../products/ingredients_screen.dart';
import 'notifications_screen.dart';

class OwnerHomeScreen extends StatelessWidget {
  final ValueChanged<int> onNavigateTab;

  const OwnerHomeScreen({super.key, required this.onNavigateTab});

  @override
  Widget build(BuildContext context) {
    final isWide = ElyraBreakpoints.isWide(context);
    return isWide
        ? _buildWideDashboard(context)
        : _buildMobileHome(context);
  }

  /// Mobile Home reproducing FigCraft `Home` (257 / 1242 / 2994) 1:1.
  /// Every vertical offset below is taken from the frame's node y-values.
  Widget _buildMobileHome(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final firstName = store.ownerName.split(' ').first;
    final outletShort = store.currentOutlet.name.split('·').first.trim();
    final (taskFill, taskStroke) = plan.taskBoxColors;
    final (hlSoft, hlHead) = plan.highlightTextColors;
    final (peekGrad, peekTitle, peekColor) = plan.highlightPeek;

    return ListView(
      padding: EdgeInsets.only(
        top: elyraDesignTop(context) - 50,
        bottom: 28,
      ),
      children: [
        // Top Header (262): y 50..120
        SizedBox(
          height: 120,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: 16,
                top: 50,
                child: Text(
                  'Good evening, $firstName!',
                  style: ElyraText.body(
                    size: 13,
                    color: ElyraColors.textMuted,
                    height: 16 / 13,
                  ),
                ),
              ),
              Positioned(
                left: 16,
                top: 74.5,
                child: RichText(
                  text: TextSpan(
                    style: ElyraText.h1(
                      size: 28,
                      letterSpacing: -0.28,
                      height: 35 / 28,
                    ),
                    children: [
                      const TextSpan(text: 'Elyra'),
                      if (plan != ElyraPlan.standard)
                        TextSpan(
                          text: ' ${plan.shortLabel}',
                          style: TextStyle(color: plan.wordmarkSuffixColor),
                        ),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 298,
                top: 78,
                child: GestureDetector(
                  onTap: () => store.setMode(AppMode.staff),
                  child: const ElyraProfileCircleIcon(),
                ),
              ),
              Positioned(
                left: 352,
                top: 79,
                child: GestureDetector(
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const NotificationsScreen(),
                    ),
                  ),
                  child: ElyraBellIcon(
                    unreadCount: store.unreadNotificationCount,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14), // 120 → 134
        // Hero Cards Carousel (275): 402×136
        SizedBox(
          height: 136,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            clipBehavior: Clip.none,
            children: [
              _HeroSalesCard(
                plan: plan,
                subtitle: 'Shift #04 · $outletShort',
                amount: store.salesHidden
                    ? 'Rp •••••••'
                    : formatRp(store.totalTodayRevenue),
                hidden: store.salesHidden,
                onToggleHidden: store.toggleSalesHidden,
                onRecentOrders: () => onNavigateTab(2),
              ),
              const SizedBox(width: 10),
              Align(
                alignment: Alignment.topCenter,
                child: Container(
                  width: 280,
                  height: 128,
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  alignment: Alignment.topLeft,
                  decoration: BoxDecoration(
                    color: const Color(0xFF0B6E4F),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Text(
                    'Cash Drawer',
                    style: ElyraText.body(
                      size: 15,
                      weight: FontWeight.w700,
                      color: Colors.white,
                      height: 19 / 15,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 9), // 270 → 279
        // Carousel Dots (295)
        SizedBox(
          height: 10,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _Dot(size: 8, color: plan.accent),
              const SizedBox(width: 8),
              const _Dot(size: 7, color: Color(0xFFD9D9D9)),
              const SizedBox(width: 8),
              const _Dot(size: 7, color: Color(0xFFD9D9D9)),
            ],
          ),
        ),
        const SizedBox(height: 24), // 289 → 313
        const _HomeSectionHeading('Store Tasks'),
        const SizedBox(height: 15), // 336 → 351
        // Store Tasks Carousel (320): 402×106
        SizedBox(
          height: 106,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            clipBehavior: Clip.none,
            children: [
              _HomeWhiteCard(
                width: 338,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const IngredientsScreen()),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      left: 16,
                      top: 21,
                      child: ElyraInventoryBoxGlyph(
                        accent: taskFill,
                        strokeColor: taskStroke,
                        softBg: plan.accentSoft,
                      ),
                    ),
                    Positioned(
                      left: 86,
                      top: 18,
                      width: 236,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const _Dot(size: 8, color: ElyraColors.danger),
                              const SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  'Inventory Alert · ${store.lowIngredientCount} items low',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: ElyraText.body(
                                    size: 12,
                                    weight: FontWeight.w500,
                                    color: ElyraColors.textMuted,
                                    height: 15 / 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          SizedBox(
                            width: 228,
                            child: Text(
                              'Restock Arabica Beans & Oat Milk soon!',
                              maxLines: 2,
                              style: ElyraText.body(
                                size: 15,
                                weight: FontWeight.w700,
                                height: 21 / 15,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              _HomeWhiteCard(
                width: 300,
                onTap: () => onNavigateTab(2),
                child: Stack(
                  children: [
                    Positioned(
                      left: 16,
                      top: 21,
                      child: Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: ElyraColors.tealSoft,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        padding: const EdgeInsets.only(left: 19, top: 18),
                        alignment: Alignment.topLeft,
                        child: Container(
                          width: 18,
                          height: 20,
                          decoration: BoxDecoration(
                            color: ElyraColors.teal,
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20), // 457 → 477
        const _HomeSectionHeading('Sales Highlights'),
        const SizedBox(height: 17), // 500 → 517
        // Highlights Carousel (335): 402×164
        SizedBox(
          height: 164,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            clipBehavior: Clip.none,
            children: [
              Align(
                alignment: Alignment.topCenter,
                child: Container(
                  width: 338,
                  height: 158,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: plan.highlightGradient,
                      stops: const [0.0, 0.55, 1.0],
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        left: 210,
                        top: -45,
                        child: _Dot(
                          size: 150,
                          color: Colors.white.withValues(alpha: 0.13),
                        ),
                      ),
                      Positioned(
                        left: 190,
                        top: 85,
                        child: _Dot(
                          size: 110,
                          color: Colors.white.withValues(alpha: 0.09),
                        ),
                      ),
                      Positioned(
                        left: 18,
                        top: 20,
                        child: Text(
                          "This week's performance",
                          style: ElyraText.body(
                            size: 11.5,
                            weight: FontWeight.w500,
                            color: hlSoft,
                            height: 14 / 11.5,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 18,
                        top: 44,
                        child: Text(
                          'Sales up +18%\nfrom last week!',
                          style: ElyraText.h1(
                            size: 21,
                            letterSpacing: 0,
                            height: 25 / 21,
                            color: hlHead,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 18,
                        top: 126,
                        child: Text(
                          '42 orders · Avg. Rp 58.300',
                          style: ElyraText.body(
                            size: 10.5,
                            weight: FontWeight.w500,
                            color: hlSoft,
                            height: 13 / 10.5,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 228,
                        top: 46,
                        child: _MiniChartCard(bars: plan.highlightBars),
                      ),
                      Positioned(
                        left: 302,
                        top: 12,
                        child: Container(
                          width: 24,
                          height: 24,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.91),
                            shape: BoxShape.circle,
                          ),
                          child: const ElyraVector(
                            ref: 4,
                            width: 8,
                            height: 8,
                            strokeColor: ElyraColors.textSecondary,
                            strokeWidth: 1.6,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Align(
                alignment: Alignment.topCenter,
                child: Container(
                  width: 260,
                  height: 158,
                  padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
                  alignment: Alignment.topLeft,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: peekGrad,
                    ),
                  ),
                  child: Text(
                    peekTitle,
                    style: ElyraText.body(
                      size: 18,
                      weight: FontWeight.w700,
                      color: peekColor,
                      height: 23 / 18,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildWideDashboard(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final isDesktop = ElyraBreakpoints.isDesktop(context);

    final kpis = [
      (
        "TODAY'S REVENUE (${plan.supportsMultiOutlet ? 'ALL OUTLETS' : 'MAIN OUTLET'})",
        formatRp(store.totalTodayRevenue),
        '▲ +14.2% vs yesterday',
        ElyraColors.tealText,
        true,
      ),
      (
        'PAID TRANSACTIONS',
        '${store.totalTodayOrders} Orders',
        'Avg basket ${formatRp(store.totalTodayRevenue ~/ (store.totalTodayOrders == 0 ? 1 : store.totalTodayOrders))}',
        ElyraColors.textMuted,
        false,
      ),
      (
        'EST. GROSS PROFIT',
        formatRp((store.totalTodayRevenue * 0.54).round()),
        '53.9% recipe margin',
        ElyraColors.tealText,
        false,
      ),
      (
        'LOW STOCK ALERTS',
        '${store.lowIngredientCount} Items',
        'Arabica Beans, Oat Milk +1',
        ElyraColors.amberText,
        true,
      ),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // KPI Row
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: isDesktop ? 4 : 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: isDesktop ? 1.75 : 2.0,
            children: [
              for (final k in kpis)
                ElyraCard(
                  borderColor: k.$5 ? plan.accent : ElyraColors.border,
                  borderWidth: k.$5 ? 1.4 : 1,
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        k.$1,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: ElyraText.label(size: 10),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        k.$2,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: ElyraText.h2(
                          size: 21,
                          color: k.$1.contains('PROFIT')
                              ? ElyraColors.tealText
                              : k.$1.contains('LOW STOCK')
                                  ? plan.accentText
                                  : ElyraColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        k.$3,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: ElyraText.body(
                          size: 11.5,
                          weight: FontWeight.w600,
                          color: k.$4,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 18),
          // Middle Split: Chart + Orders | Outlet Split + Top Menu + Plan Card
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 12,
                child: Column(
                  children: [
                    ElyraCard(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '7-Day Sales Trend',
                                      style: ElyraText.h2(size: 17),
                                    ),
                                    Text(
                                      'Combined revenue · ${store.outlets.first.name.split('·').first.trim()}${plan.supportsMultiOutlet ? ' & Kemang Booth' : ''}',
                                      style: ElyraText.body(
                                        size: 12,
                                        color: ElyraColors.textMuted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              ElyraPill(
                                label: 'Total: Rp 18.42M',
                                bg: ElyraColors.tealSoft,
                                fg: ElyraColors.tealText,
                                fontSize: 11.5,
                              ),
                            ],
                          ),
                          const SizedBox(height: 22),
                          SizedBox(
                            height: 180,
                            child: SalesBarChart(plan: plan),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    ElyraCard(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Text(
                                'Recent Orders',
                                style: ElyraText.h2(size: 17),
                              ),
                              const Spacer(),
                              TextButton(
                                onPressed: () => onNavigateTab(2),
                                child: Text(
                                  'View All Orders →',
                                  style: ElyraText.body(
                                    size: 12.5,
                                    weight: FontWeight.w700,
                                    color: plan.accentText,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          for (final o in store.orders.take(4)) ...[
                            _OrderMiniRow(order: o),
                            const SizedBox(height: 8),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 18),
              Expanded(
                flex: 7,
                child: Column(
                  children: [
                    ElyraCard(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Outlet Split (Today)',
                            style: ElyraText.h2(size: 16.5),
                          ),
                          const SizedBox(height: 14),
                          _OutletSplitBar(
                            label: 'Main Outlet · Senopati',
                            amount: 'Rp 1.82M (74%)',
                            value: 0.74,
                            color: plan.accent,
                          ),
                          if (plan.supportsMultiOutlet) ...[
                            const SizedBox(height: 14),
                            const _OutletSplitBar(
                              label: 'Kemang Pop-Up Booth',
                              amount: 'Rp 630K (26%)',
                              value: 0.26,
                              color: ElyraColors.plum,
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    ElyraCard(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Top Selling Menu',
                            style: ElyraText.h2(size: 16.5),
                          ),
                          const SizedBox(height: 12),
                          _TopMenuRow(
                            rank: 1,
                            title: 'Iced Oat Latte',
                            meta: '34 cups sold · 54.7% margin',
                            value: 'Rp 1.088K',
                            highlight: true,
                            plan: plan,
                          ),
                          const SizedBox(height: 8),
                          _TopMenuRow(
                            rank: 2,
                            title: 'Kopi Susu Aren',
                            meta: '28 cups sold · 58.2% margin',
                            value: 'Rp 784K',
                            plan: plan,
                          ),
                          const SizedBox(height: 8),
                          _TopMenuRow(
                            rank: 3,
                            title: 'Butter Croissant',
                            meta: '19 pcs sold · 48.0% margin',
                            value: 'Rp 532K',
                            plan: plan,
                          ),
                          const SizedBox(height: 8),
                          _TopMenuRow(
                            rank: 4,
                            title: 'Cold Brew Tonic',
                            meta: '14 cups sold · 51.3% margin',
                            value: 'Rp 476K',
                            plan: plan,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: ElyraColors.dark,
                        borderRadius: BorderRadius.circular(ElyraRadii.lg),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${plan.displayName.toUpperCase()} · OWNER PORTAL',
                                  style: ElyraText.label(
                                    color: plan.accentOnDark,
                                    size: 10,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  plan == ElyraPlan.lite
                                      ? 'Free forever · No expiry'
                                      : 'Active until 1 Jan 2027',
                                  style: ElyraText.h3(
                                    size: 14,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  'Auto-pay QRIS ·••• 8842 · ${plan.priceLabel}/mo',
                                  style: ElyraText.body(
                                    size: 11,
                                    color: const Color(0xFFCCCCCC),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          ElyraPrimaryButton.plan(
                            plan: plan,
                            label: 'Manage',
                            height: 36,
                            fullWidth: false,
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) =>
                                    const SubscriptionHistoryScreen(),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

}

class SalesBarChart extends StatelessWidget {
  final ElyraPlan plan;

  const SalesBarChart({super.key, required this.plan});

  @override
  Widget build(BuildContext context) {
    const data = [
      ('Mon', 0.56, false, false),
      ('Tue', 0.68, false, false),
      ('Wed', 0.78, false, false),
      ('Thu', 0.62, false, false),
      ('Fri', 0.84, false, false),
      ('Sat (Peak)', 0.96, true, false),
      ('Today', 0.74, false, true),
    ];
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (final d in data)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Expanded(
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: FractionallySizedBox(
                        heightFactor: d.$2,
                        widthFactor: 0.78,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: d.$4
                                ? plan.accent
                                : d.$3
                                    ? ElyraColors.plum
                                    : d.$1 == 'Fri'
                                        ? plan.accentSoft
                                        : const Color(0xFFE5E6EB),
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(10),
                            ),
                            border: d.$1 == 'Fri'
                                ? Border.all(
                                    color: plan.accent.withValues(alpha: 0.55),
                                  )
                                : null,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    d.$1,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: ElyraText.body(
                      size: 11,
                      weight: (d.$3 || d.$4)
                          ? FontWeight.w700
                          : FontWeight.w500,
                      color: d.$4
                          ? plan.accentText
                          : d.$3
                              ? ElyraColors.plum
                              : ElyraColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _OutletSplitBar extends StatelessWidget {
  final String label;
  final String amount;
  final double value;
  final Color color;

  const _OutletSplitBar({
    required this.label,
    required this.amount,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: Text(label, style: ElyraText.h3(size: 13))),
            Text(
              amount,
              style: ElyraText.body(
                size: 12,
                weight: FontWeight.w700,
                color: color == ElyraColors.amber
                    ? ElyraColors.amberText
                    : color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            value: value,
            minHeight: 8,
            backgroundColor: ElyraColors.inputBg,
            valueColor: AlwaysStoppedAnimation(color),
          ),
        ),
      ],
    );
  }
}

class _TopMenuRow extends StatelessWidget {
  final int rank;
  final String title;
  final String meta;
  final String value;
  final bool highlight;
  final ElyraPlan plan;

  const _TopMenuRow({
    required this.rank,
    required this.title,
    required this.meta,
    required this.value,
    this.highlight = false,
    required this.plan,
  });

  @override
  Widget build(BuildContext context) {
    return ElyraCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      color: highlight ? plan.accentTint : ElyraColors.surfaceMuted,
      borderColor: highlight ? plan.accent : ElyraColors.borderSoft,
      radius: ElyraRadii.md,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('$rank. $title', style: ElyraText.h3(size: 13)),
                Text(
                  meta,
                  style: ElyraText.body(
                    size: 11,
                    color: ElyraColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          Text(
            value,
            style: ElyraText.h3(
              size: 13,
              color: highlight ? ElyraColors.tealText : ElyraColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderMiniRow extends StatelessWidget {
  final PosOrder order;

  const _OrderMiniRow({required this.order});

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = switch (order.method) {
      PaymentMethod.qris => (ElyraColors.tealSoft, ElyraColors.tealText),
      PaymentMethod.cash => (ElyraColors.amberSoft, ElyraColors.amberText),
      PaymentMethod.debitCard => (ElyraColors.plumSoft, ElyraColors.plum),
    };
    return ElyraCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      color: ElyraColors.surfaceMuted,
      borderColor: ElyraColors.borderSoft,
      radius: ElyraRadii.md,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '#${order.id} · ${order.tableLabel}',
                  style: ElyraText.h3(size: 13.5),
                ),
                Text(
                  '${order.itemSummaries.join(', ')} · ${order.cashierName}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: ElyraText.body(
                    size: 11.5,
                    color: ElyraColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(formatRp(order.total), style: ElyraText.h3(size: 13.5)),
          const SizedBox(width: 8),
          ElyraPill(
            label: '${order.method.shortTag} · Paid',
            bg: bg,
            fg: fg,
            fontSize: 10,
          ),
        ],
      ),
    );
  }
}


class _Dot extends StatelessWidget {
  final double size;
  final Color color;

  const _Dot({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _HomeSectionHeading extends StatelessWidget {
  final String text;

  const _HomeSectionHeading(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16),
      child: SizedBox(
        height: 23,
        child: Text(
          text,
          style: ElyraText.body(size: 18, weight: FontWeight.w700, height: 23 / 18),
        ),
      ),
    );
  }
}

/// White card (cr 20, shadow 0/4/14 #000@0.06) — `Task Card Primary/Peek`.
class _HomeWhiteCard extends StatelessWidget {
  final double width;
  final Widget child;
  final VoidCallback? onTap;

  const _HomeWhiteCard({required this.width, required this.child, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: SizedBox(
        width: width,
        height: 98,
        child: ElyraCard(
          radius: 20,
          padding: EdgeInsets.zero,
          onTap: onTap,
          child: child,
        ),
      ),
    );
  }
}

/// `Hero Sales Card` (276): 370×128, #202124, cr 24, shadow (0,6,16,#000@0.10).
class _HeroSalesCard extends StatelessWidget {
  final ElyraPlan plan;
  final String subtitle;
  final String amount;
  final bool hidden;
  final VoidCallback onToggleHidden;
  final VoidCallback onRecentOrders;

  const _HeroSalesCard({
    required this.plan,
    required this.subtitle,
    required this.amount,
    required this.hidden,
    required this.onToggleHidden,
    required this.onRecentOrders,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: Container(
        width: 370,
        height: 128,
        decoration: BoxDecoration(
          color: ElyraColors.dark,
          borderRadius: BorderRadius.circular(24),
          boxShadow: const [
            BoxShadow(
              color: Color(0x1A000000),
              offset: Offset(0, 6),
              blurRadius: 16,
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              left: 16,
              top: 18,
              child: ElyraHeroPosTile(accent: plan.accentOnDark),
            ),
            Positioned(
              left: 64,
              top: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Today's Sales",
                    style: ElyraText.body(
                      size: 15.5,
                      weight: FontWeight.w700,
                      color: Colors.white,
                      height: 19 / 15.5,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: ElyraText.body(
                      size: 12,
                      color: const Color(0xFFB0B3B8),
                      height: 15 / 12,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              right: 49,
              top: 26,
              child: Text(
                amount,
                style: ElyraText.body(
                  size: 17,
                  weight: FontWeight.w700,
                  color: Colors.white,
                  height: 21 / 17,
                ),
              ),
            ),
            Positioned(
              left: 332,
              top: 27,
              child: GestureDetector(
                onTap: onToggleHidden,
                child: ElyraEyeIcon(color: Colors.white, slashed: !hidden),
              ),
            ),
            Positioned(
              left: 16,
              top: 70,
              child: Material(
                color: const Color(0xFF111214),
                borderRadius: BorderRadius.circular(14),
                child: InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: onRecentOrders,
                  child: SizedBox(
                    width: 338,
                    height: 42,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Recent Orders',
                          style: ElyraText.body(
                            size: 14,
                            weight: FontWeight.w600,
                            color: Colors.white,
                            height: 18 / 14,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const ElyraVector(
                          ref: 3,
                          width: 9,
                          height: 5,
                          strokeColor: Colors.white,
                          strokeWidth: 1.8,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// `Mini Chart Card` (342): 88×88 white, cr 16, shadow (0,6,12,#000@0.09).
class _MiniChartCard extends StatelessWidget {
  final List<Color> bars;

  const _MiniChartCard({required this.bars});

  @override
  Widget build(BuildContext context) {
    const geo = [(14.0, 18.0), (30.0, 28.0), (46.0, 24.0), (62.0, 38.0)];
    return Container(
      width: 88,
      height: 88,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x17000000),
            offset: Offset(0, 6),
            blurRadius: 12,
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            left: 10,
            top: 10,
            child: Container(
              width: 40,
              height: 18,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: ElyraColors.tealSoft,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Text(
                '+18%',
                style: ElyraText.body(
                  size: 10,
                  weight: FontWeight.w700,
                  color: ElyraColors.tealText,
                  height: 1,
                ),
              ),
            ),
          ),
          for (var i = 0; i < 4; i++)
            Positioned(
              left: geo[i].$1,
              top: 76 - geo[i].$2,
              child: Container(
                width: 11,
                height: geo[i].$2,
                decoration: BoxDecoration(
                  color: bars[i],
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(3),
                  ),
                ),
              ),
            ),
          const Positioned(
            left: 11,
            top: 76,
            child: SizedBox(
              width: 66,
              height: 1.5,
              child: ColoredBox(color: Color(0xFFE5E7EB)),
            ),
          ),
        ],
      ),
    );
  }
}
