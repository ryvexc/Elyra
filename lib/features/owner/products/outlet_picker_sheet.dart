import 'package:flutter/material.dart';
import '../../../core/state/elyra_scope.dart';
import '../../../core/theme/elyra_plan.dart';
import '../../../core/theme/elyra_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/elyra_cards.dart';
import '../../../shared/widgets/elyra_sheet.dart';

Future<void> showOutletPickerDrawer(BuildContext context) {
  return showElyraDrawer<void>(
    context: context,
    builder: (ctx) {
      final store = ctx.elyra;
      final plan = store.plan;
      final available = plan.supportsMultiOutlet
          ? store.outlets
          : [store.outlets.first];
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Select Outlet', style: ElyraText.h2(size: 20)),
          const SizedBox(height: 4),
          Text(
            plan.supportsMultiOutlet
                ? 'Choose which outlet catalog and orders you want to view.'
                : 'Elyra Lite includes 1 active outlet. Upgrade to unlock multi-outlet.',
            style: ElyraText.body(color: ElyraColors.textMuted),
          ),
          const SizedBox(height: 16),
          for (final o in available) ...[
            ElyraCard(
              onTap: () {
                store.selectOutlet(o.id);
                Navigator.of(ctx).pop();
              },
              color: store.selectedOutletId == o.id
                  ? plan.accentTint
                  : ElyraColors.surface,
              borderColor: store.selectedOutletId == o.id
                  ? plan.accent
                  : ElyraColors.border,
              borderWidth: store.selectedOutletId == o.id ? 1.8 : 1,
              child: Row(
                children: [
                  ElyraIconBadge(
                    icon: Icons.storefront_rounded,
                    bg: plan.accentSoft,
                    fg: plan.accentText,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(o.name, style: ElyraText.h3(size: 14)),
                        Text(
                          '${o.todayOrders} orders · ${formatRp(o.todayRevenue)}',
                          style: ElyraText.body(
                            size: 11.5,
                            color: ElyraColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (store.selectedOutletId == o.id)
                    Icon(Icons.check_circle_rounded, color: plan.accent),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
        ],
      );
    },
  );
}
