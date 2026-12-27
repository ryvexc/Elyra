import 'package:flutter/material.dart';
import '../../../core/state/elyra_scope.dart';
import '../../../core/theme/elyra_plan.dart';
import '../../../core/theme/elyra_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/elyra_ambient_header.dart';
import '../../../shared/widgets/elyra_brand_mark.dart';
import '../../../shared/widgets/elyra_buttons.dart';
import '../../../shared/widgets/elyra_cards.dart';
import '../../../shared/widgets/elyra_responsive.dart';
import '../../upgrade/upgrade_plan_screen.dart';
import 'outlet_detail_screen.dart';

/// Matches FigCraft Frame `More - Outlets Clicked` (2228 / 2766 / 3754).
class OutletsScreen extends StatelessWidget {
  const OutletsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final visibleOutlets =
        plan.supportsMultiOutlet ? store.outlets : [store.outlets.first];
    final ratio = (visibleOutlets.length / plan.maxOutlets).clamp(0.1, 1.0);

    return Scaffold(
      backgroundColor: ElyraColors.bg,
      body: ElyraAmbientBackdrop(
        plan: plan,
        child: Column(
          children: [
            const ElyraSubPageAppBar(title: 'Outlets & Counters'),
            Expanded(
              child: ElyraContentMaxWidth(
                maxWidth: 820,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                  children: [
                    // Dark Quota Card matching FigCraft 2228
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
                              '${plan.displayName} Quota',
                              style: ElyraText.body(
                                size: 12,
                                color: const Color(0xFFB0B3B8),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${visibleOutlets.length} / ${plan.maxOutlets} Outlets Active',
                              style: ElyraText.h1(
                                size: 22,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 14),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: LinearProgressIndicator(
                                value: ratio,
                                minHeight: 7,
                                backgroundColor: const Color(0xFF3C3E44),
                                valueColor:
                                    AlwaysStoppedAnimation(plan.accentOnDark),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    for (var i = 0; i < visibleOutlets.length; i++) ...[
                      Builder(builder: (_) {
                        final o = visibleOutlets[i];
                        final selected = store.selectedOutletId == o.id;
                        return ElyraCard(
                          onTap: () {
                            store.selectOutlet(o.id);
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => OutletDetailScreen(
                                  outlet: o,
                                  counterNumber: i + 1,
                                ),
                              ),
                            );
                          },
                          borderColor: selected ? plan.accent : null,
                          borderWidth: selected ? 1.6 : 1,
                          radius: 22,
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  if (i == 0)
                                    ElyraBrandMark(
                                      size: 44,
                                      radius: 14,
                                      background: ElyraColors.dark,
                                      letterColor: plan.accentOnDark,
                                    )
                                  else
                                    Container(
                                      width: 44,
                                      height: 44,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        color: ElyraColors.plumSoft,
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      child: Text(
                                        initialsOf(o.name),
                                        style: ElyraText.h2(
                                          size: 16,
                                          color: ElyraColors.plum,
                                        ),
                                      ),
                                    ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          o.name,
                                          style: ElyraText.h3(size: 15),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          o.address,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: ElyraText.body(
                                            size: 12,
                                            color: ElyraColors.textMuted,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              Row(
                                children: [
                                  Flexible(
                                    child: ElyraPill(
                                      label: 'Open · Counter 0${i + 1}',
                                      bg: ElyraColors.tealSoft,
                                      fg: ElyraColors.tealText,
                                      fontSize: 11,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 5,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Flexible(
                                    child: Text(
                                      '${formatRp(o.todayRevenue)} today',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.right,
                                      style: ElyraText.h3(size: 13.5),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      }),
                      const SizedBox(height: 12),
                    ],
                  ],
                ),
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: ElyraPrimaryButton.plan(
                  plan: plan,
                  label: plan.supportsMultiOutlet
                      ? '+ Add New Outlet'
                      : 'Upgrade for Multi-Outlet',
                  height: 52,
                  onPressed: () {
                    if (!plan.supportsMultiOutlet) {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const UpgradePlanScreen(),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Add New Outlet form opened (demo).'),
                        ),
                      );
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
