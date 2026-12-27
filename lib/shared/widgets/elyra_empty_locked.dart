import 'package:flutter/material.dart';
import '../../core/theme/elyra_plan.dart';
import '../../core/theme/elyra_tokens.dart';
import 'elyra_buttons.dart';
import 'elyra_cards.dart';

class ElyraLockedFeatureCard extends StatelessWidget {
  final ElyraPlan requiredPlan;
  final String featureTitle;
  final String description;
  final VoidCallback onUpgrade;

  const ElyraLockedFeatureCard({
    super.key,
    required this.requiredPlan,
    required this.featureTitle,
    required this.description,
    required this.onUpgrade,
  });

  @override
  Widget build(BuildContext context) {
    return ElyraCard(
      padding: const EdgeInsets.all(24),
      borderColor: requiredPlan.accent.withValues(alpha: 0.5),
      color: requiredPlan.accentTint,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ElyraIconBadge(
            icon: Icons.lock_rounded,
            bg: requiredPlan.accentSoft,
            fg: requiredPlan.accentText,
            size: 56,
            radius: 16,
          ),
          const SizedBox(height: 14),
          ElyraPlanBadge(requiredPlan: requiredPlan),
          const SizedBox(height: 12),
          Text(
            featureTitle,
            style: ElyraText.h2(size: 20),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: ElyraText.body(color: ElyraColors.textSecondary),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          ElyraPrimaryButton.plan(
            plan: requiredPlan,
            label: 'Upgrade to ${requiredPlan.displayName}',
            trailingIcon: Icons.arrow_forward_rounded,
            onPressed: onUpgrade,
          ),
        ],
      ),
    );
  }
}
