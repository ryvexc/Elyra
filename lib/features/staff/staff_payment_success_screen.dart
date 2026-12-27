import 'package:flutter/material.dart';
import '../../core/state/elyra_models.dart';
import '../../core/state/elyra_scope.dart';
import '../../core/theme/elyra_plan.dart';
import '../../core/theme/elyra_tokens.dart';
import '../../core/utils/formatters.dart';
import '../../shared/widgets/elyra_ambient_header.dart';
import '../../shared/widgets/elyra_buttons.dart';
import '../../shared/widgets/elyra_cards.dart';

/// Matches FigCraft `Staff - Payment Success` (12446).
class StaffPaymentSuccessScreen extends StatelessWidget {
  final LastCompletedSale sale;

  const StaffPaymentSuccessScreen({super.key, required this.sale});

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final o = sale.order;

    final (paidBg, paidFg) = switch (o.method) {
      PaymentMethod.cash => (plan.accentSoft, plan.accentText),
      PaymentMethod.qris => (ElyraColors.tealSoft, ElyraColors.tealText),
      PaymentMethod.debitCard => (ElyraColors.plumSoft, ElyraColors.plum),
    };

    return Scaffold(
      body: ElyraAmbientBackdrop(
        plan: ElyraPlan.lite,
        height: 220,
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(22, 28, 22, 24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 460),
                child: Column(
                  children: [
                    Container(
                      width: 84,
                      height: 84,
                      decoration: BoxDecoration(
                        color: ElyraColors.tealSoft,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: ElyraColors.teal,
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.check_rounded,
                        size: 40,
                        color: ElyraColors.tealText,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text('Payment Successful!', style: ElyraText.h1(size: 26)),
                    const SizedBox(height: 4),
                    Text(
                      'Order #${o.id} · Paid via ${o.method.label}',
                      style: ElyraText.body(color: ElyraColors.textMuted),
                    ),
                    const SizedBox(height: 22),
                    ElyraCard(
                      padding: const EdgeInsets.all(22),
                      radius: ElyraRadii.xl,
                      child: Column(
                        children: [
                          Text(
                            'TOTAL PAID',
                            style: ElyraText.label(size: 11),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            formatRp(o.total),
                            style: ElyraText.h1(size: 32),
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            child: Divider(),
                          ),
                          Row(
                            children: [
                              Text(
                                'Paid by',
                                style: ElyraText.body(
                                  size: 13,
                                  color: ElyraColors.textMuted,
                                ),
                              ),
                              const Spacer(),
                              ElyraPill(
                                label: o.method.label,
                                bg: paidBg,
                                fg: paidFg,
                                fontSize: 12,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 5,
                                ),
                              ),
                            ],
                          ),
                          if (o.method == PaymentMethod.cash) ...[
                            const SizedBox(height: 10),
                            _Row('Cash Received', formatRp(sale.cashReceived)),
                            const SizedBox(height: 10),
                            _Row(
                              'Change Due',
                              formatRp(o.changeDue),
                              valueColor: ElyraColors.tealText,
                              labelColor: ElyraColors.tealText,
                              boldLabel: true,
                            ),
                          ],
                          if (o.method == PaymentMethod.debitCard) ...[
                            const SizedBox(height: 10),
                            _Row('Terminal', sale.edcTerminal),
                            const SizedBox(height: 10),
                            _Row('Approval', sale.edcApproval),
                          ],
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 14),
                            child: Divider(),
                          ),
                          _Row('Order Type', 'Dine-in · ${o.tableLabel}'),
                          const SizedBox(height: 8),
                          _Row('Cashier', '${o.cashierName} (Shift #05)'),
                          const SizedBox(height: 8),
                          _Row(
                            'Items',
                            '${o.itemSummaries.length} items · 27 Dec 2026',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: ElyraOutlineButton(
                            label: 'Print Receipt',
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Receipt #${o.id} printed (demo).',
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElyraOutlineButton(
                            label: 'Send Digital',
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Digital receipt sent (demo).'),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ElyraPrimaryButton.plan(
                      plan: plan,
                      label: 'New Order',
                      height: 54,
                      onPressed: () =>
                          Navigator.of(context).popUntil((r) => r.isFirst),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final String l;
  final String v;
  final Color valueColor;
  final Color labelColor;
  final bool boldLabel;

  const _Row(
    this.l,
    this.v, {
    this.valueColor = ElyraColors.textPrimary,
    this.labelColor = ElyraColors.textMuted,
    this.boldLabel = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          l,
          style: ElyraText.body(
            size: 12.5,
            weight: boldLabel ? FontWeight.w700 : FontWeight.w400,
            color: labelColor,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            v,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.right,
            style: ElyraText.h3(size: 13, color: valueColor),
          ),
        ),
      ],
    );
  }
}
