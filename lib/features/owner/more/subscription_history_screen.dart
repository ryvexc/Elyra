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

/// Matches FigCraft Frame `More - Subscription History Clicked` (4093).
class SubscriptionHistoryScreen extends StatefulWidget {
  const SubscriptionHistoryScreen({super.key});

  @override
  State<SubscriptionHistoryScreen> createState() =>
      _SubscriptionHistoryScreenState();
}

class _SubscriptionHistoryScreenState extends State<SubscriptionHistoryScreen> {
  int _filter = 0; // 0=All, 1=Paid, 2=Scheduled

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final invoices = store.invoices.where((inv) {
      if (_filter == 1) return inv.status == 'Paid';
      if (_filter == 2) return inv.status == 'Scheduled';
      return true;
    }).toList();

    return Scaffold(
      backgroundColor: ElyraColors.bg,
      body: ElyraAmbientBackdrop(
        plan: plan,
        child: Column(
          children: [
            const ElyraSubPageAppBar(title: 'Subscription History'),
            Expanded(
              child: ElyraContentMaxWidth(
                maxWidth: 780,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 6, 16, 16),
                  children: [
                    // Dark Active Subscription Hero Card matching FigCraft 4093
                    DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: ElyraShadows.hero,
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: ElyraColors.dark,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                ElyraBrandMark(
                                  size: 38,
                                  radius: 12,
                                  background: const Color(0xFF2D2F35),
                                  letterColor: plan.accentOnDark,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Current Plan',
                                        style: ElyraText.body(
                                          size: 11.5,
                                          color: const Color(0xFFB0B3B8),
                                        ),
                                      ),
                                      Text(
                                        plan.displayName,
                                        style: ElyraText.h2(
                                          size: 18,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const ElyraPill(
                                  label: 'Active',
                                  bg: ElyraColors.tealSoft,
                                  fg: ElyraColors.tealText,
                                  fontSize: 11.5,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 6,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            ElyraDotText(
                              text: plan == ElyraPlan.lite
                                  ? 'Active forever · No expiry'
                                  : 'Active until 1 Jan 2027',
                              dotColor: ElyraColors.teal,
                              textColor: Colors.white,
                              fontSize: 15,
                              weight: FontWeight.w700,
                              dotSize: 8,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              plan == ElyraPlan.lite
                                  ? 'Upgrade anytime for multi-outlet & Absensi'
                                  : '5 days left · Auto-renews 1 Jan 2027',
                              style: ElyraText.body(
                                size: 12,
                                color: plan.accentOnDark,
                              ),
                            ),
                            const SizedBox(height: 12),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: LinearProgressIndicator(
                                value: 0.84,
                                minHeight: 6,
                                backgroundColor: const Color(0xFF3C3E44),
                                valueColor:
                                    AlwaysStoppedAnimation(plan.accentOnDark),
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 12),
                              child: Divider(
                                height: 1,
                                color: Color(0xFF32343A),
                              ),
                            ),
                            Text(
                              '${plan.priceLabel} / month · QRIS •••• 8842',
                              style: ElyraText.body(
                                size: 12,
                                color: const Color(0xFFB0B3B8),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        const Expanded(
                          child: ElyraSectionHeader(title: 'Payment History'),
                        ),
                        Text(
                          '${store.invoices.length} invoices',
                          style: ElyraText.body(
                            size: 12,
                            color: ElyraColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 36,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        clipBehavior: Clip.none,
                        children: [
                          ElyraFilterPill(
                            label: 'All',
                            selected: _filter == 0,
                            onTap: () => setState(() => _filter = 0),
                          ),
                          const SizedBox(width: 8),
                          ElyraFilterPill(
                            label: 'Paid',
                            selected: _filter == 1,
                            onTap: () => setState(() => _filter = 1),
                          ),
                          const SizedBox(width: 8),
                          ElyraFilterPill(
                            label: 'Scheduled',
                            selected: _filter == 2,
                            onTap: () => setState(() => _filter = 2),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    for (final inv in invoices) ...[
                      Builder(builder: (_) {
                        final isSched = inv.status == 'Scheduled';
                        return ElyraCard(
                          radius: 20,
                          padding: const EdgeInsets.all(15),
                          borderColor: isSched ? plan.accent : null,
                          borderWidth: isSched ? 1.4 : 1,
                          child: Row(
                            children: [
                              ElyraIconBadge(
                                icon: Icons.receipt_long_rounded,
                                bg: isSched
                                    ? ElyraColors.amberSoft
                                    : ElyraColors.tealSoft,
                                fg: isSched
                                    ? ElyraColors.amberDeep
                                    : ElyraColors.tealText,
                                size: 42,
                                radius: 13,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      inv.planName,
                                      style: ElyraText.h3(size: 14),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      inv.period,
                                      style: ElyraText.body(
                                        size: 11.5,
                                        color: ElyraColors.textMuted,
                                      ),
                                    ),
                                    Text(
                                      '${inv.id} · ${inv.method}',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: ElyraText.body(
                                        size: 11,
                                        color: ElyraColors.textMuted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    formatRp(inv.amount),
                                    style: ElyraText.h3(size: 14),
                                  ),
                                  const SizedBox(height: 5),
                                  ElyraPill(
                                    label: inv.status,
                                    bg: isSched
                                        ? const Color(0xFFFFEDD5)
                                        : ElyraColors.tealSoft,
                                    fg: isSched
                                        ? const Color(0xFF9A3412)
                                        : ElyraColors.tealText,
                                    fontSize: 10.5,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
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
                ),
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ElyraOutlineButton(
                      label: 'Manage Payment Method',
                      bg: ElyraColors.surface,
                      borderColor: ElyraColors.border,
                      fg: ElyraColors.textPrimary,
                      height: 48,
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Exported Elyra_Billing_Dec2026.xlsx (demo).',
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    ElyraPrimaryButton.plan(
                      plan: plan,
                      label: plan == ElyraPlan.pro
                          ? 'Manage Current Plan'
                          : 'Upgrade to Elyra Pro',
                      height: 52,
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const UpgradePlanScreen(),
                        ),
                      ),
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
