import 'dart:async';
import 'package:flutter/material.dart';
import '../../core/state/elyra_scope.dart';
import '../../core/theme/elyra_plan.dart';
import '../../core/theme/elyra_tokens.dart';
import '../../core/utils/formatters.dart';
import '../../shared/widgets/elyra_ambient_header.dart';
import '../../shared/widgets/elyra_brand_mark.dart';
import '../../shared/widgets/elyra_buttons.dart';
import '../../shared/widgets/elyra_cards.dart';
import '../../shared/widgets/elyra_responsive.dart';
import 'staff_payment_success_screen.dart';

/// Matches FigCraft `Staff - Payment QRIS Process` on Mobile (12582)
/// and Desktop/Tablet Wide Screen.
class StaffQrisScreen extends StatefulWidget {
  const StaffQrisScreen({super.key});

  @override
  State<StaffQrisScreen> createState() => _StaffQrisScreenState();
}

class _StaffQrisScreenState extends State<StaffQrisScreen> {
  int _secondsLeft = 298; // 04:58
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (_secondsLeft > 0) setState(() => _secondsLeft -= 1);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _formattedTimer {
    final m = (_secondsLeft ~/ 60).toString().padLeft(2, '0');
    final s = (_secondsLeft % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  void _complete() {
    final store = context.elyra;
    final sale = store.completeSale();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => StaffPaymentSuccessScreen(sale: sale)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final isWide = ElyraBreakpoints.isWide(context);

    final qrInnerCard = Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: ElyraColors.border),
      ),
      child: Column(
        children: [
          ElyraPill(
            label: 'QRIS',
            bg: plan.accentSoft,
            fg: plan.accentText,
            fontSize: 11,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 5),
          ),
          const SizedBox(height: 12),
          Image.asset(
            'assets/images/qris_elyra_1043.png',
            width: isWide ? 244 : 220,
            height: isWide ? 244 : 220,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 12),
          Text(
            store.qrisMerchantName,
            textAlign: TextAlign.center,
            style: ElyraText.label(
              color: ElyraColors.textPrimary,
              size: 10.5,
            ),
          ),
        ],
      ),
    );

    if (!isWide) {
      // Exact FigCraft Mobile 12582 layout: Back inside card, CTA outside
      return Scaffold(
        body: ElyraAmbientBackdrop(
          plan: plan,
          child: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 24),
              children: [
                Row(
                  children: [
                    ElyraCircleBackButton(
                      onTap: () => Navigator.of(context).maybePop(),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'QRIS Payment',
                        style: ElyraText.h2(size: 21),
                      ),
                    ),
                    ElyraPill(
                      label: 'Table 04',
                      bg: plan.accentSoft,
                      fg: plan.accentText,
                      fontSize: 12,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 7,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ElyraCard(
                  padding: const EdgeInsets.all(20),
                  radius: ElyraRadii.xl,
                  child: Column(
                    children: [
                      Text('QRIS Payment', style: ElyraText.h1(size: 23)),
                      const SizedBox(height: 2),
                      Text(
                        'Scan the QR code below to pay',
                        style: ElyraText.body(
                          size: 12.5,
                          color: ElyraColors.textMuted,
                        ),
                      ),
                      const SizedBox(height: 16),
                      qrInnerCard,
                      const SizedBox(height: 18),
                      Text(
                        'Total Payment',
                        style: ElyraText.body(
                          size: 12,
                          color: ElyraColors.textMuted,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        formatRp(store.cartTotal),
                        style: ElyraText.h1(size: 32),
                      ),
                      const SizedBox(height: 10),
                      ElyraPill(
                        label: 'Waiting for payment',
                        icon: Icons.schedule_rounded,
                        bg: plan.accentTint,
                        fg: plan.accentText,
                        borderColor: plan.accent,
                        fontSize: 12,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 8,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Expires in $_formattedTimer · Auto-checks every 3s',
                        style: ElyraText.body(
                          size: 11.5,
                          color: ElyraColors.textMuted,
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 14),
                        child: Divider(),
                      ),
                      Row(
                        children: [
                          Text(
                            'Order ${store.currentOrderCode} · ${store.cartItemCount} items',
                            style: ElyraText.body(
                              size: 12,
                              color: ElyraColors.textSecondary,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            store.currentCashier.name,
                            style: ElyraText.h3(size: 12),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Transaction ID: ELY-QR-20261227-${store.orderSeq}',
                        style: ElyraText.body(
                          size: 11,
                          color: ElyraColors.textMuted,
                        ),
                      ),
                      const SizedBox(height: 14),
                      ElyraOutlineButton(
                        label: 'Back',
                        onPressed: () => Navigator.of(context).maybePop(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                ElyraPrimaryButton.plan(
                  plan: plan,
                  label: 'Check Payment Status',
                  height: 54,
                  onPressed: _complete,
                ),
              ],
            ),
          ),
        ),
      );
    }

    // Wide Screen dark top bar + side-by-side buttons
    return Scaffold(
      backgroundColor: ElyraColors.bg,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(64),
        child: Container(
          color: ElyraColors.dark,
          child: SafeArea(
            bottom: false,
            child: Container(
              height: 64,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  ElyraBrandMark(
                    size: 34,
                    radius: 10,
                    background: plan.accent,
                    letterColor: plan.onAccent,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'QRIS Payment',
                      style: ElyraText.brand(size: 16.5, color: Colors.white),
                    ),
                  ),
                  ElyraPill(
                    label: 'Table 04',
                    bg: plan.accent,
                    fg: plan.onAccent,
                    fontSize: 11.5,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                  ),
                  const SizedBox(width: 8),
                  TextButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    style: TextButton.styleFrom(
                      backgroundColor: ElyraColors.darkElevated,
                      foregroundColor: Colors.white,
                      shape: const StadiumBorder(
                        side: BorderSide(color: ElyraColors.darkBorder),
                      ),
                    ),
                    child: Text(
                      '← Checkout',
                      style: ElyraText.body(
                        size: 12,
                        weight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 660),
            child: ElyraCard(
              padding: const EdgeInsets.all(30),
              radius: ElyraRadii.xl,
              child: Column(
                children: [
                  Text('QRIS Payment', style: ElyraText.h1(size: 24)),
                  const SizedBox(height: 4),
                  Text(
                    'Scan the QR code below to pay',
                    style: ElyraText.body(color: ElyraColors.textMuted),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(width: 344, child: qrInnerCard),
                  const SizedBox(height: 20),
                  Text(
                    'Total Payment',
                    style: ElyraText.body(
                      size: 12.5,
                      color: ElyraColors.textMuted,
                    ),
                  ),
                  Text(formatRp(store.cartTotal), style: ElyraText.h1(size: 32)),
                  const SizedBox(height: 12),
                  ElyraPill(
                    label: 'Waiting for payment',
                    icon: Icons.schedule_rounded,
                    bg: plan.accentSoft,
                    fg: plan.accentText,
                    borderColor: plan.accent,
                    fontSize: 12,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Expires in $_formattedTimer · Auto-checks every 3s · Order ${store.currentOrderCode} · ${store.currentCashier.name}',
                    style: ElyraText.body(
                      size: 11.5,
                      color: ElyraColors.textMuted,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: ElyraOutlineButton(
                          label: 'Back',
                          onPressed: () => Navigator.of(context).maybePop(),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: ElyraPrimaryButton.plan(
                          plan: plan,
                          label: 'Check Payment Status',
                          height: 48,
                          onPressed: _complete,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
