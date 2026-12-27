import 'package:flutter/material.dart';
import '../../../core/state/elyra_models.dart';
import '../../../core/state/elyra_scope.dart';
import '../../../core/theme/elyra_plan.dart';
import '../../../core/theme/elyra_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/elyra_cards.dart';
import '../../../shared/widgets/elyra_icons.dart';
import '../../../shared/widgets/elyra_responsive.dart';
import '../products/outlet_picker_sheet.dart';
import 'order_detail_screen.dart';

/// Matches FigCraft Frame `Orders` (510 / 1494 / 3247).
class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  OrderStatus? _statusFilter;

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final isWide = ElyraBreakpoints.isWide(context);

    final filtered = store.orders.where((o) {
      return _statusFilter == null || o.status == _statusFilter;
    }).toList();

    final paidCount =
        store.orders.where((o) => o.status == OrderStatus.completed).length;
    final pendingCount =
        store.orders.where((o) => o.status == OrderStatus.preparing).length;
    final refundCount =
        store.orders.where((o) => o.status == OrderStatus.refunded).length;

    return Stack(
      children: [
        ListView(
          padding: EdgeInsets.fromLTRB(
            isWide ? 24 : 16,
            isWide ? 20 : elyraDesignTop(context) + 4, // y=54
            isWide ? 24 : 16,
            92,
          ),
          children: [
            // Header (title 26px, filter button 40x40 pure white + shadow)
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (!isWide)
                        Text(
                          'Orders',
                          style: ElyraText.h1(size: 26, letterSpacing: -0.26),
                        ),
                      const SizedBox(height: 1),
                      Text(
                        '${store.totalTodayOrders} orders today · Shift #05',
                        style: ElyraText.body(
                          size: 13,
                          color: ElyraColors.textBodyMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                DecoratedBox(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x12000000),
                        offset: Offset(0, 3),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Material(
                    color: ElyraColors.surface,
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => showOutletPickerDrawer(context),
                      child: const SizedBox(
                        width: 40,
                        height: 40,
                        child: Center(child: ElyraFilterBarsIcon()),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22), // 104 → 126
            // Dark Shift Sales Summary Card (370×106, cr=24, hero shadow)
            DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                boxShadow: ElyraShadows.hero,
              ),
              child: Container(
                constraints: const BoxConstraints(minHeight: 106),
                padding: const EdgeInsets.fromLTRB(18, 16, 18, 14),
                decoration: BoxDecoration(
                  color: ElyraColors.dark,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Shift #05 Total Sales',
                      style: ElyraText.body(
                        size: 11.5,
                        weight: FontWeight.w500,
                        color: const Color(0xFFB0B3B8),
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      formatRp(store.totalTodayRevenue),
                      style: ElyraText.h1(
                        size: 24,
                        color: Colors.white,
                        letterSpacing: -0.24,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 16,
                      runSpacing: 4,
                      children: [
                        ElyraDotText(
                          text: '$paidCount Paid',
                          dotColor: ElyraColors.teal,
                          textColor: const Color(0xFFE5E7EB),
                          fontSize: 12,
                          weight: FontWeight.w500,
                          dotSize: 7,
                        ),
                        ElyraDotText(
                          text: '$pendingCount Pending',
                          dotColor: plan.accentOnDark,
                          textColor: const Color(0xFFE5E7EB),
                          fontSize: 12,
                          weight: FontWeight.w500,
                          dotSize: 7,
                        ),
                        ElyraDotText(
                          text: '$refundCount Refund',
                          dotColor: const Color(0xFFEF4444),
                          textColor: const Color(0xFFE5E7EB),
                          fontSize: 12,
                          weight: FontWeight.w500,
                          dotSize: 7,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20), // 232 → 252
            // Order Status Chips (h=36, cr=18, gap=8)
            SizedBox(
              height: 36,
              child: ListView(
                scrollDirection: Axis.horizontal,
                clipBehavior: Clip.none,
                children: [
                  ElyraFilterPill(
                    label: 'All (${store.orders.length})',
                    selected: _statusFilter == null,
                    onTap: () => setState(() => _statusFilter = null),
                  ),
                  const SizedBox(width: 8),
                  ElyraFilterPill(
                    label: 'Paid',
                    selected: _statusFilter == OrderStatus.completed,
                    onTap: () =>
                        setState(() => _statusFilter = OrderStatus.completed),
                  ),
                  const SizedBox(width: 8),
                  ElyraFilterPill(
                    label: 'Pending',
                    selected: _statusFilter == OrderStatus.preparing,
                    onTap: () =>
                        setState(() => _statusFilter = OrderStatus.preparing),
                  ),
                  const SizedBox(width: 8),
                  ElyraFilterPill(
                    label: 'Refunded',
                    selected: _statusFilter == OrderStatus.refunded,
                    onTap: () =>
                        setState(() => _statusFilter = OrderStatus.refunded),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'Today · 27 Dec 2026',
              style: ElyraText.body(
                size: 14,
                weight: FontWeight.w700,
                color: ElyraColors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            for (final o in filtered) ...[
              _OrderCard(
                order: o,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => OrderDetailScreen(order: o),
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ],
        ),
        Positioned(
          right: 16,
          bottom: 14,
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              boxShadow: ElyraShadows.tintedGlow(plan.accent, alpha: 0.31),
            ),
            child: Material(
              color: plan.accent,
              borderRadius: BorderRadius.circular(24),
              child: InkWell(
                borderRadius: BorderRadius.circular(24),
                onTap: () => store.setMode(AppMode.staff),
                child: SizedBox(
                  width: 136,
                  height: 48,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElyraPlusIcon(
                        size: 12,
                        strokeWidth: 2.2,
                        color: plan.onAccent,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'New Sale',
                        style: ElyraText.body(
                          size: 14,
                          weight: FontWeight.w700,
                          color: plan.onAccent,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _OrderCard extends StatelessWidget {
  final PosOrder order;
  final VoidCallback onTap;

  const _OrderCard({required this.order, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final tileKind = order.status == OrderStatus.refunded
        ? 'refund'
        : switch (order.method) {
            PaymentMethod.qris => 'qris',
            PaymentMethod.cash => 'cash',
            PaymentMethod.debitCard => 'card',
          };
    final (pillBg, pillFg, pillLabel) = switch (order.status) {
      OrderStatus.completed => (
          ElyraColors.tealSoft,
          ElyraColors.tealText,
          'Paid',
        ),
      OrderStatus.preparing => (
          const Color(0xFFFFEDD5),
          const Color(0xFF9A3412),
          'Pending',
        ),
      OrderStatus.refunded => (
          ElyraColors.dangerSoft,
          const Color(0xFFB91C1C),
          'Refunded',
        ),
    };
    return SizedBox(
      height: 80,
      child: ElyraCard(
        radius: 20,
        onTap: onTap,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        child: Row(
          children: [
            ElyraOrderPayTile(kind: tileKind),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '#${order.id}',
                    style: ElyraText.body(
                      size: 14.5,
                      weight: FontWeight.w700,
                      color: ElyraColors.textPrimary,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${order.method.label} · ${order.itemSummaries.length} ${order.itemSummaries.length == 1 ? 'item' : 'items'} · ${order.timeLabel}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: ElyraText.body(
                      size: 12,
                      color: ElyraColors.textMuted,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  formatRp(order.total),
                  style: ElyraText.body(
                    size: 14.5,
                    weight: FontWeight.w700,
                    color: ElyraColors.textPrimary,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 5),
                Container(
                  height: 22,
                  padding: const EdgeInsets.symmetric(horizontal: 11),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: pillBg,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Text(
                    pillLabel,
                    style: ElyraText.body(
                      size: 11,
                      weight: FontWeight.w600,
                      color: pillFg,
                      height: 1,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
