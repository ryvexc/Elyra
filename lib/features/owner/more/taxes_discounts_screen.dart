import 'package:flutter/material.dart';
import '../../../core/state/elyra_scope.dart';
import '../../../core/theme/elyra_plan.dart';
import '../../../core/theme/elyra_tokens.dart';
import '../../../shared/widgets/elyra_ambient_header.dart';
import '../../../shared/widgets/elyra_cards.dart';
import '../../../shared/widgets/elyra_empty_locked.dart';
import '../../../shared/widgets/elyra_responsive.dart';
import '../../upgrade/upgrade_plan_screen.dart';

class TaxesDiscountsScreen extends StatelessWidget {
  const TaxesDiscountsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;

    return ElyraSubPageScaffold(
      plan: plan,
      title: 'Taxes & Discounts',
      body: ElyraContentMaxWidth(
        maxWidth: 760,
        child: !plan.supportsTaxesDiscounts
            ? Padding(
                padding: const EdgeInsets.all(20),
                child: Center(
                  child: ElyraLockedFeatureCard(
                    requiredPlan: ElyraPlan.standard,
                    featureTitle: 'Unlock Taxes & Discounts',
                    description:
                        'Configure PPN sales tax, dine-in service charges, and automated promo rules starting on Elyra Standard.',
                    onUpgrade: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const UpgradePlanScreen(),
                      ),
                    ),
                  ),
                ),
              )
            : ListView(
                padding: const EdgeInsets.fromLTRB(18, 12, 18, 28),
                children: [
                  for (final rule in store.taxRules) ...[
                    ElyraCard(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          ElyraIconBadge(
                            icon: Icons.percent_rounded,
                            bg: plan.accentSoft,
                            fg: plan.accentText,
                            size: 44,
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${rule.name} (${rule.ratePercent.toStringAsFixed(rule.ratePercent % 1 == 0 ? 0 : 1)}%)',
                                  style: ElyraText.h3(size: 14.5),
                                ),
                                Text(
                                  rule.description,
                                  style: ElyraText.body(
                                    size: 12,
                                    color: ElyraColors.textMuted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Switch(
                            value: rule.enabled,
                            activeTrackColor: plan.accent,
                            onChanged: (v) => store.toggleTaxRule(rule.id, v),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                ],
              ),
      ),
    );
  }
}
