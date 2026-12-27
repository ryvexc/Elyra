import 'package:flutter/material.dart';
import '../../core/state/elyra_models.dart';
import '../../core/state/elyra_scope.dart';
import '../../core/theme/elyra_plan.dart';
import '../../core/theme/elyra_tokens.dart';
import '../../core/utils/formatters.dart';
import '../../shared/widgets/elyra_buttons.dart';
import '../../shared/widgets/elyra_cards.dart';
import '../../shared/widgets/elyra_responsive.dart';

/// Matches FigCraft `Staff - Orders Queue` (12347).
class StaffOrdersQueueScreen extends StatefulWidget {
  const StaffOrdersQueueScreen({super.key});

  @override
  State<StaffOrdersQueueScreen> createState() => _StaffOrdersQueueScreenState();
}

class _StaffOrdersQueueScreenState extends State<StaffOrdersQueueScreen> {
  int _tab = 0; // 0 All, 1 Pending, 2 Preparing, 3 Completed

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final isWide = ElyraBreakpoints.isWide(context);
    final pendingCount =
        store.orders.where((o) => o.status == OrderStatus.preparing).length;
    final doneCount =
        store.orders.where((o) => o.status == OrderStatus.completed).length;

    final filtered = store.orders.where((o) {
      if (_tab == 1 || _tab == 2) return o.status == OrderStatus.preparing;
      if (_tab == 3) return o.status == OrderStatus.completed;
      return true;
    }).toList();

    return ListView(
      padding: EdgeInsets.fromLTRB(
        isWide ? 24 : 18,
        isWide ? 20 : 12,
        isWide ? 24 : 18,
        28,
      ),
      children: [
        Text('Orders', style: ElyraText.h1(size: isWide ? 24 : 30)),
        Text(
          'Shift #05 · Counter 01 · Live Queue',
          style: ElyraText.body(size: 12.5, color: ElyraColors.textMuted),
        ),
        const SizedBox(height: 14),
        // Dark Shift Summary Hero
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: ElyraColors.dark,
            borderRadius: BorderRadius.circular(ElyraRadii.xl),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Shift #05 Summary · ${store.orders.length} Orders',
                style: ElyraText.body(
                  size: 12,
                  color: const Color(0xFFCCCCCC),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                formatRp(store.orders.fold(0, (s, o) => s + o.total)),
                style: ElyraText.h1(size: 28, color: Colors.white),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 16,
                children: [
                  ElyraDotText(
                    text: '$pendingCount Pending',
                    dotColor: plan.accentOnDark,
                    textColor: plan.accentOnDark,
                    weight: FontWeight.w700,
                  ),
                  ElyraDotText(
                    text: '$doneCount Completed',
                    dotColor: ElyraColors.teal,
                    textColor: ElyraColors.teal,
                    weight: FontWeight.w700,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 36,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              for (final (i, lbl) in [
                (0, 'All (${store.orders.length})'),
                (1, 'Pending ($pendingCount)'),
                (2, 'Preparing'),
                (3, 'Completed'),
              ]) ...[
                ElyraFilterPill(
                  label: lbl,
                  selected: _tab == i,
                  onTap: () => setState(() => _tab = i),
                ),
                const SizedBox(width: 8),
              ],
            ],
          ),
        ),
        const SizedBox(height: 14),
        for (var i = 0; i < filtered.length; i++) ...[
          Builder(builder: (_) {
            final o = filtered[i];
            final isPending = o.status == OrderStatus.preparing;
            return ElyraCard(
              padding: const EdgeInsets.all(16),
              borderColor: isPending ? plan.accent : ElyraColors.border,
              borderWidth: isPending ? 1.6 : 1,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '#${o.id} · ${o.tableLabel}',
                          style: ElyraText.h3(size: 15),
                        ),
                      ),
                      Text(formatRp(o.total), style: ElyraText.h3(size: 15)),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${o.itemSummaries.join(', ')} · ${o.method.label}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: ElyraText.body(
                      size: 12,
                      color: ElyraColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${o.timeLabel} · ${o.customerName}',
                          style: ElyraText.body(
                            size: 11.5,
                            color: ElyraColors.textMuted,
                          ),
                        ),
                      ),
                      if (isPending)
                        ElyraPrimaryButton.plan(
                          plan: plan,
                          label: 'Mark Done',
                          height: 32,
                          fullWidth: false,
                          onPressed: () => store.updateOrderStatus(
                            o.id,
                            OrderStatus.completed,
                          ),
                        )
                      else
                        const ElyraPill(
                          label: 'Done',
                          bg: ElyraColors.tealSoft,
                          fg: ElyraColors.tealText,
                        ),
                    ],
                  ),
                ],
              ),
            );
          }),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}
