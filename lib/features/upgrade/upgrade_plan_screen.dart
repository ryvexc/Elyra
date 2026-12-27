import 'package:flutter/material.dart';
import '../../core/state/elyra_scope.dart';
import '../../core/theme/elyra_plan.dart';
import '../../core/theme/elyra_tokens.dart';
import '../../shared/widgets/elyra_ambient_header.dart';
import '../../shared/widgets/elyra_buttons.dart';
import '../../shared/widgets/elyra_cards.dart';
import '../../shared/widgets/elyra_responsive.dart';

/// Matches FigCraft Frame `Upgrade Plan` (14129).
class UpgradePlanScreen extends StatelessWidget {
  const UpgradePlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final current = store.plan;
    final isWide = ElyraBreakpoints.isWide(context);

    final proCard = _ProUpgradeCard(
      isCurrent: current == ElyraPlan.pro,
      onSelect: () {
        store.setPlan(ElyraPlan.pro);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Switched workspace to Elyra Pro.')),
        );
        Navigator.of(context).maybePop();
      },
    );

    final stdCard = _CompactPlanCard(
      plan: ElyraPlan.standard,
      badge: 'POPULAR',
      subtitle: 'For single-brand cafes & small teams',
      priceSuffix: '/ month · Includes Taxes & Discounts',
      ctaLabel: current == ElyraPlan.standard
          ? 'Current Plan'
          : 'Get Elyra Standard',
      isCurrent: current == ElyraPlan.standard,
      onSelect: () {
        store.setPlan(ElyraPlan.standard);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Switched workspace to Elyra Standard.'),
          ),
        );
        Navigator.of(context).maybePop();
      },
    );

    final liteCard = _CompactPlanCard(
      plan: ElyraPlan.lite,
      badge: 'FREE FOREVER',
      subtitle: 'For solo sellers & pop-ups · 1 outlet',
      priceSuffix: 'forever · Upgrade anytime',
      ctaLabel:
          current == ElyraPlan.lite ? 'Current Plan' : 'Switch to Elyra Lite',
      isCurrent: current == ElyraPlan.lite,
      onSelect: () {
        store.setPlan(ElyraPlan.lite);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Switched workspace to Elyra Lite.')),
        );
        Navigator.of(context).maybePop();
      },
    );

    return Scaffold(
      backgroundColor: ElyraColors.bg,
      body: ElyraAmbientBackdrop(
        plan: ElyraPlan.pro,
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
                child: Row(
                  children: [
                    DecoratedBox(
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x14000000),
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
                          onTap: () => Navigator.of(context).maybePop(),
                          child: const SizedBox(
                            width: 40,
                            height: 40,
                            child: Icon(
                              Icons.close_rounded,
                              size: 20,
                              color: ElyraColors.textPrimary,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const Spacer(),
                    ElyraPill(
                      label: 'Current: ${current.shortLabel}',
                      bg: current.accentSoft,
                      fg: current.accentText,
                      borderColor: current.accent.withValues(alpha: 0.45),
                      fontSize: 11.5,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 6,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 6, 16, 24),
                  child: ElyraContentMaxWidth(
                    maxWidth: 1120,
                    child: isWide
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: proCard),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  children: [
                                    stdCard,
                                    const SizedBox(height: 16),
                                    liteCard,
                                  ],
                                ),
                              ),
                            ],
                          )
                        : Column(
                            children: [
                              proCard,
                              const SizedBox(height: 16),
                              stdCard,
                              const SizedBox(height: 16),
                              liteCard,
                            ],
                          ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProUpgradeCard extends StatelessWidget {
  final bool isCurrent;
  final VoidCallback onSelect;

  const _ProUpgradeCard({
    required this.isCurrent,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    const features = [
      'Staff Attendance (Absensi) with live photo & GPS',
      'Up to 6 outlets & 24 staff accounts',
      'Multi-outlet attendance history & Excel export',
      'Full QRIS & Bank Card (EDC) settlement logs',
      'Priority cloud backup & 24/7 POS support',
    ];

    return ElyraCard(
      padding: const EdgeInsets.all(22),
      borderColor: ElyraColors.plum.withValues(alpha: 0.55),
      borderWidth: 1.4,
      radius: 26,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ElyraPill(
            label: 'RECOMMENDED',
            bg: ElyraColors.plumSoft,
            fg: ElyraColors.plum,
            fontSize: 10,
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          ),
          const SizedBox(height: 12),
          Text(
            'Elyra Pro',
            style: ElyraText.brand(size: 32, color: ElyraColors.plum),
          ),
          const SizedBox(height: 2),
          Text(
            'For growing multi-outlet businesses',
            style: ElyraText.body(size: 13.5, color: ElyraColors.textBodyMuted),
          ),
          const SizedBox(height: 16),
          Text(
            'Rp 100.000',
            style: ElyraText.h1(size: 26, letterSpacing: -0.26),
          ),
          const SizedBox(height: 2),
          Text(
            'Billed monthly · per workspace',
            style: ElyraText.body(size: 12, color: ElyraColors.textMuted),
          ),
          const SizedBox(height: 16),
          ElyraPrimaryButton.plan(
            plan: ElyraPlan.pro,
            label: isCurrent ? 'Current Plan' : 'Get Elyra Pro',
            height: 52,
            onPressed: isCurrent ? null : onSelect,
          ),
          const SizedBox(height: 10),
          Center(
            child: Text(
              'Cancel or switch plan anytime',
              style: ElyraText.body(size: 12, color: ElyraColors.textBodyMuted),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Divider(color: ElyraColors.borderSoft),
          ),
          Text(
            'Everything in Standard, plus:',
            style: ElyraText.h3(size: 13.5),
          ),
          const SizedBox(height: 12),
          for (final feat in features)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 1),
                    child: Icon(
                      Icons.check_rounded,
                      size: 16,
                      color: ElyraColors.plum,
                    ),
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Text(
                      feat,
                      style: ElyraText.body(
                        size: 13,
                        color: ElyraColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 6),
          Text(
            'Billing & plan terms apply',
            style: ElyraText.body(
              size: 11.5,
              color: ElyraColors.textBodyMuted,
            ).copyWith(
              decoration: TextDecoration.underline,
              decorationColor: ElyraColors.textBodyMuted,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Upgrade takes effect immediately. Remaining days on your current plan are prorated on the next invoice.',
            style: ElyraText.body(
              size: 11,
              color: ElyraColors.textMuted,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _CompactPlanCard extends StatelessWidget {
  final ElyraPlan plan;
  final String badge;
  final String subtitle;
  final String priceSuffix;
  final String ctaLabel;
  final bool isCurrent;
  final VoidCallback onSelect;

  const _CompactPlanCard({
    required this.plan,
    required this.badge,
    required this.subtitle,
    required this.priceSuffix,
    required this.ctaLabel,
    required this.isCurrent,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return ElyraCard(
      padding: const EdgeInsets.all(20),
      borderColor: plan.accent,
      borderWidth: 1.4,
      radius: 26,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ElyraPill(
            label: badge,
            bg: plan.accentSoft,
            fg: plan.accentText,
            fontSize: 10,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          ),
          const SizedBox(height: 10),
          Text(
            plan.displayName,
            style: ElyraText.brand(size: 28, color: plan.accentText),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: ElyraText.body(size: 13, color: ElyraColors.textBodyMuted),
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(plan.priceLabel, style: ElyraText.h1(size: 22)),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  priceSuffix,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: ElyraText.body(
                    size: 12,
                    color: ElyraColors.textMuted,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ElyraPrimaryButton.plan(
            plan: plan,
            label: ctaLabel,
            height: 48,
            showShadow: false,
            onPressed: isCurrent ? null : onSelect,
          ),
        ],
      ),
    );
  }
}
