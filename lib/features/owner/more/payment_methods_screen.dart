import 'package:flutter/material.dart';
import '../../../core/state/elyra_models.dart';
import '../../../core/state/elyra_scope.dart';
import '../../../core/theme/elyra_tokens.dart';
import '../../../shared/widgets/elyra_ambient_header.dart';
import '../../../shared/widgets/elyra_buttons.dart';
import '../../../shared/widgets/elyra_cards.dart';
import '../../../shared/widgets/elyra_responsive.dart';
import 'payment_card_setup_screen.dart';
import 'payment_qris_setup_screen.dart';

/// Matches FigCraft Frame `More - Payment Methods Clicked` (13286).
class PaymentMethodsScreen extends StatelessWidget {
  const PaymentMethodsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final activeCount = (store.cashEnabled ? 1 : 0) +
        (store.qrisEnabled ? 1 : 0) +
        (store.cardEnabled ? 1 : 0);

    return Scaffold(
      backgroundColor: ElyraColors.bg,
      body: ElyraAmbientBackdrop(
        plan: plan,
        child: Column(
          children: [
            ElyraSubPageAppBar(
              title: 'Payment Methods',
              actions: [
                ElyraPill(
                  label: '$activeCount Active',
                  bg: ElyraColors.tealSoft,
                  fg: ElyraColors.tealText,
                  fontSize: 11.5,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                ),
              ],
            ),
            Expanded(
              child: ElyraContentMaxWidth(
                maxWidth: 760,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 6, 16, 16),
                  children: [
                    // Dark Summary Card matching FigCraft 13286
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
                              'ACCEPTED AT CHECKOUT · ${store.currentOutlet.name.split('·').first.trim().toUpperCase()}',
                              style: ElyraText.label(
                                size: 10.5,
                                color: const Color(0xFFB0B3B8),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '$activeCount / 3 Methods Enabled',
                              style: ElyraText.h1(
                                size: 22,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 12),
                            const Wrap(
                              spacing: 18,
                              children: [
                                ElyraDotText(
                                  text: 'Cash',
                                  dotColor: ElyraColors.amber,
                                  textColor: ElyraColors.amber,
                                  fontSize: 12,
                                ),
                                ElyraDotText(
                                  text: 'QRIS',
                                  dotColor: ElyraColors.teal,
                                  textColor: Color(0xFF5EEAD4),
                                  fontSize: 12,
                                ),
                                ElyraDotText(
                                  text: 'Debit / Card',
                                  dotColor: ElyraColors.plumOnDark,
                                  textColor: ElyraColors.plumOnDark,
                                  fontSize: 12,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Padding(
                      padding: EdgeInsets.only(left: 4),
                      child: ElyraSectionHeader(title: 'Configure Methods'),
                    ),
                    const SizedBox(height: 10),
                    _PaymentMethodCard(
                      icon: Icons.payments_outlined,
                      iconBg: ElyraColors.amberSoft,
                      iconFg: ElyraColors.amber,
                      title: 'Cash',
                      subtitle: 'Change calculation enabled',
                      enabled: store.cashEnabled,
                      onToggle: (v) =>
                          store.togglePaymentMethod(PaymentMethod.cash, v),
                      footerLeft: Text(
                        'Quick presets: Exact, 100K, 150K, 200K',
                        style: ElyraText.body(
                          size: 11.5,
                          color: ElyraColors.textBodyMuted,
                        ),
                      ),
                      footerRight: const ElyraPill(
                        label: 'Default',
                        bg: ElyraColors.amberSoft,
                        fg: ElyraColors.amberDeep,
                        fontSize: 11,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _PaymentMethodCard(
                      icon: Icons.qr_code_2_rounded,
                      iconBg: ElyraColors.tealSoft,
                      iconFg: ElyraColors.tealText,
                      title: 'QRIS',
                      subtitle: 'NMID ${store.qrisNmid} · 0.7% MDR',
                      enabled: store.qrisEnabled,
                      onToggle: (v) =>
                          store.togglePaymentMethod(PaymentMethod.qris, v),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const PaymentQrisSetupScreen(),
                        ),
                      ),
                      footerLeft: const ElyraPill(
                        label: 'Dynamic QR · Active',
                        bg: ElyraColors.tealSoft,
                        fg: ElyraColors.tealText,
                        fontSize: 11,
                      ),
                      footerRight: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Setup QRIS', style: ElyraText.h3(size: 12.5)),
                          const SizedBox(width: 2),
                          const Icon(Icons.chevron_right_rounded, size: 17),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    _PaymentMethodCard(
                      icon: Icons.credit_card_rounded,
                      iconBg: ElyraColors.plumSoft,
                      iconFg: ElyraColors.plum,
                      title: 'Debit / Card (EDC)',
                      subtitle: '${store.edcBank} EDC · TID ${store.edcMid.substring(store.edcMid.length - 8)}',
                      enabled: store.cardEnabled,
                      onToggle: (v) =>
                          store.togglePaymentMethod(PaymentMethod.debitCard, v),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const PaymentCardSetupScreen(),
                        ),
                      ),
                      footerLeft: const ElyraPill(
                        label: 'Visa · MC · GPN',
                        bg: ElyraColors.plumSoft,
                        fg: ElyraColors.plum,
                        fontSize: 11,
                      ),
                      footerRight: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Setup Card', style: ElyraText.h3(size: 12.5)),
                          const SizedBox(width: 2),
                          const Icon(Icons.chevron_right_rounded, size: 17),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F2F6),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.info_outline_rounded,
                            size: 18,
                            color: ElyraColors.textSecondary,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Enabled methods appear automatically on Staff POS Checkout. Settlement account changes apply next business day.',
                              style: ElyraText.body(
                                size: 11.5,
                                color: ElyraColors.textBodyMuted,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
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
                  label: 'Save Payment Settings',
                  height: 52,
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Payment method settings saved.'),
                      ),
                    );
                    Navigator.of(context).maybePop();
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

class _PaymentMethodCard extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconFg;
  final String title;
  final String subtitle;
  final bool enabled;
  final ValueChanged<bool> onToggle;
  final VoidCallback? onTap;
  final Widget footerLeft;
  final Widget footerRight;

  const _PaymentMethodCard({
    required this.icon,
    required this.iconBg,
    required this.iconFg,
    required this.title,
    required this.subtitle,
    required this.enabled,
    required this.onToggle,
    this.onTap,
    required this.footerLeft,
    required this.footerRight,
  });

  @override
  Widget build(BuildContext context) {
    return ElyraCard(
      radius: 22,
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              ElyraIconBadge(
                icon: icon,
                bg: iconBg,
                fg: iconFg,
                size: 42,
                radius: 13,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: ElyraText.h3(size: 14.5)),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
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
              Switch(
                value: enabled,
                activeThumbColor: Colors.white,
                activeTrackColor: ElyraColors.teal,
                onChanged: onToggle,
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Divider(height: 1, color: Color(0xFFF2F2F5)),
          ),
          Row(
            children: [
              Expanded(child: Align(alignment: Alignment.centerLeft, child: footerLeft)),
              const SizedBox(width: 8),
              footerRight,
            ],
          ),
        ],
      ),
    );
  }
}
