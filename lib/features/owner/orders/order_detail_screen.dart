import 'package:flutter/material.dart';
import '../../../core/state/elyra_models.dart';
import '../../../core/state/elyra_scope.dart';
import '../../../core/theme/elyra_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/elyra_ambient_header.dart';
import '../../../shared/widgets/elyra_buttons.dart';
import '../../../shared/widgets/elyra_cards.dart';

/// Matches FigCraft Frame `Orders - Order Card Clicked` (2188).
class OrderDetailScreen extends StatelessWidget {
  final PosOrder order;

  const OrderDetailScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final outlet = store.outlets
            .where((o) => o.id == order.outletId)
            .map((o) => o.name)
            .firstOrNull ??
        store.currentOutlet.name;

    final (pillBg, pillFg, pillLabel) = switch (order.status) {
      OrderStatus.completed => (
          ElyraColors.tealSoft,
          ElyraColors.tealText,
          'Paid',
        ),
      OrderStatus.preparing => (
          ElyraColors.amberSoft,
          ElyraColors.amberText,
          'Pending',
        ),
      OrderStatus.refunded => (
          ElyraColors.dangerSoft,
          ElyraColors.danger,
          'Refunded',
        ),
    };

    return Scaffold(
      backgroundColor: ElyraColors.bg,
      body: ElyraAmbientBackdrop(
        plan: plan,
        child: Column(
          children: [
              ElyraSubPageAppBar(
                title: 'Order #${order.id}',
                actions: [
                  ElyraPill(
                    label: pillLabel,
                    bg: pillBg,
                    fg: pillFg,
                    fontSize: 11.5,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                  ),
                ],
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                  children: [
                    // Dark summary hero card matching FigCraft 2188
                    DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: ElyraShadows.hero,
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: ElyraColors.dark,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              outlet,
                              style: ElyraText.h3(
                                size: 15,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              '27 Dec 2026 · ${order.timeLabel} · ${order.tableLabel}',
                              style: ElyraText.body(
                                size: 12,
                                color: const Color(0xFFB0B3B8),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Expanded(
                                  child: Text(
                                    formatRp(order.total),
                                    style: ElyraText.h1(
                                      size: 28,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: ElyraColors.plum
                                        .withValues(alpha: 0.28),
                                    borderRadius: BorderRadius.circular(
                                      ElyraRadii.pill,
                                    ),
                                  ),
                                  child: Text(
                                    'Paid via ${order.method.label}',
                                    style: ElyraText.body(
                                      size: 11.5,
                                      weight: FontWeight.w700,
                                      color: Colors.white,
                                      height: 1.1,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // White receipt card matching FigCraft 2188
                    ElyraCard(
                      radius: 24,
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Order Items (${order.itemSummaries.length})',
                            style: ElyraText.h3(size: 15),
                          ),
                          const SizedBox(height: 14),
                          for (var i = 0; i < order.itemSummaries.length; i++) ...[
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      order.itemSummaries[i],
                                      style: ElyraText.h3(size: 14),
                                    ),
                                  ),
                                  Text(
                                    'Included',
                                    style: ElyraText.body(
                                      size: 12,
                                      color: ElyraColors.textMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (i < order.itemSummaries.length - 1)
                              const Divider(color: ElyraColors.borderSoft),
                          ],
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 10),
                            child: Divider(color: ElyraColors.borderSoft),
                          ),
                          _ReceiptRow('Cashier', order.cashierName),
                          const SizedBox(height: 6),
                          _ReceiptRow('Customer', order.customerName),
                          const SizedBox(height: 10),
                          _ReceiptRow('Subtotal', formatRp(order.subtotal)),
                          const SizedBox(height: 6),
                          _ReceiptRow(
                            'Tax & Service',
                            formatRp(order.taxAndService),
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 12),
                            child: Divider(color: ElyraColors.borderSoft),
                          ),
                          Row(
                            children: [
                              Text('Total Paid', style: ElyraText.h3(size: 15)),
                              const Spacer(),
                              Text(
                                formatRp(order.total),
                                style: ElyraText.h2(size: 18),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: ElyraOutlineButton(
                              label: 'Share Receipt',
                              bg: ElyraColors.surface,
                              borderColor: ElyraColors.border,
                              fg: ElyraColors.textPrimary,
                              height: 50,
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Receipt #${order.id} ready to share.',
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElyraPrimaryButton.plan(
                              plan: plan,
                              label: 'Print Thermal',
                              height: 50,
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Sent #${order.id} to thermal printer.',
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ElyraPrimaryButton(
                        label: 'Issue Refund',
                        bg: const Color(0xFFFEE4E2),
                        fg: const Color(0xFFB91C1C),
                        height: 48,
                        showShadow: false,
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Refund flow opened for #${order.id}.',
                              ),
                            ),
                          );
                        },
                      ),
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

class _ReceiptRow extends StatelessWidget {
  final String label;
  final String value;

  const _ReceiptRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: ElyraText.body(
            size: 13.5,
            color: ElyraColors.textBodyMuted,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: ElyraText.body(
            size: 13.5,
            weight: FontWeight.w600,
            color: ElyraColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
