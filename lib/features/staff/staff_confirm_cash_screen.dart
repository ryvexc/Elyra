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

/// Matches FigCraft `Staff - Payment Confirm - Cash` on Mobile (12629)
/// and Wide Screen dark top bar layout.
class StaffConfirmCashScreen extends StatelessWidget {
  const StaffConfirmCashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final customer = store.customerNameDraft.trim().isEmpty
        ? 'Walk-in Guest'
        : store.customerNameDraft.trim();

    return _ReceiptConfirmScaffold(
      title: 'Confirm Payment',
      wideTitle: 'Confirm Payment · Cash',
      methodPill: 'Cash',
      methodPillBg: plan.accentSoft,
      methodPillFg: plan.accentText,
      widePillBg: plan.accent,
      widePillFg: plan.onAccent,
      customerName: customer,
      helperText: 'Verify cash received before sliding to complete',
      breakdownBox: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: ElyraColors.tealSoft,
          borderRadius: BorderRadius.circular(ElyraRadii.md),
          border: Border.all(color: ElyraColors.teal.withValues(alpha: 0.45)),
        ),
        child: Column(
          children: [
            const _BkRow('Payment Method', 'Cash', ElyraColors.tealText),
            const SizedBox(height: 8),
            _BkRow(
              'Cash Received',
              formatRp(store.cashReceived),
              ElyraColors.tealText,
            ),
            const SizedBox(height: 8),
            _BkRow(
              'Change Due',
              formatRp(store.cashChangeDue),
              ElyraColors.tealText,
              bold: true,
            ),
          ],
        ),
      ),
      onSlideConfirmed: () {
        final sale = store.completeSale();
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (_) => StaffPaymentSuccessScreen(sale: sale),
          ),
        );
      },
    );
  }
}

class _ReceiptConfirmScaffold extends StatelessWidget {
  final String title;
  final String wideTitle;
  final String methodPill;
  final Color methodPillBg;
  final Color methodPillFg;
  final Color widePillBg;
  final Color widePillFg;
  final String customerName;
  final String helperText;
  final Widget breakdownBox;
  final VoidCallback onSlideConfirmed;

  const _ReceiptConfirmScaffold({
    required this.title,
    required this.wideTitle,
    required this.methodPill,
    required this.methodPillBg,
    required this.methodPillFg,
    required this.widePillBg,
    required this.widePillFg,
    required this.customerName,
    required this.helperText,
    required this.breakdownBox,
    required this.onSlideConfirmed,
  });

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final isWide = ElyraBreakpoints.isWide(context);

    final receiptCard = ElyraCard(
      padding: EdgeInsets.all(isWide ? 28 : 20),
      radius: ElyraRadii.xl,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Elyra Coffee · ${store.currentOutlet.name.split('·').first.trim()}',
            style: ElyraText.h2(size: 18),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 3),
          Text(
            'Order ${store.currentOrderCode} · Dine-in · Table 04',
            style: ElyraText.body(size: 11.5, color: ElyraColors.textMuted),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          _MetaRow(
            'Cashier',
            '${store.currentCashier.name} (${store.currentCashier.shiftLabel})',
            bold: true,
          ),
          const SizedBox(height: 6),
          _MetaRow('Customer', customerName),
          const SizedBox(height: 6),
          const _MetaRow('Date & Time', '27 Dec 2026 · 07:42', bold: true),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 14),
            child: Divider(),
          ),
          Text(
            'ORDER ITEMS (${store.cartItemCount})',
            style: ElyraText.label(size: 10.5),
          ),
          const SizedBox(height: 10),
          for (final item in store.cart) ...[
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: plan.accentSoft,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '${item.quantity}×',
                      style: ElyraText.body(
                        size: 11.5,
                        weight: FontWeight.w800,
                        color: plan.accentText,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.product.name, style: ElyraText.h3(size: 13.5)),
                        Text(
                          '${formatRp(item.product.price)} each · ${item.note}',
                          style: ElyraText.body(
                            size: 11,
                            color: ElyraColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    formatRp(item.lineTotal),
                    style: ElyraText.h3(size: 13.5),
                  ),
                ],
              ),
            ),
          ],
          const Divider(height: 18),
          _MetaRow('Subtotal', formatRp(store.cartSubtotal), bold: true),
          const SizedBox(height: 6),
          _MetaRow(
            'Tax & Service',
            formatRp(store.cartTaxAndService),
            bold: true,
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
            decoration: BoxDecoration(
              color: ElyraColors.dark,
              borderRadius: BorderRadius.circular(ElyraRadii.md),
            ),
            child: Row(
              children: [
                Text(
                  'TOTAL DUE',
                  style: ElyraText.label(
                    color: const Color(0xFFCCCCCC),
                    size: 11,
                  ),
                ),
                const Spacer(),
                Text(
                  formatRp(store.cartTotal),
                  style: ElyraText.h1(size: 24, color: Colors.white),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          breakdownBox,
        ],
      ),
    );

    final sliderFooter = Column(
      children: [
        Text(
          helperText,
          style: ElyraText.body(size: 12, color: ElyraColors.textSecondary),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        SlideToConfirmBar(
          label: 'Slide to confirm · ${formatRp(store.cartTotal)}',
          plan: plan,
          onConfirmed: onSlideConfirmed,
        ),
        const SizedBox(height: 10),
        TextButton(
          onPressed: () => Navigator.of(context).maybePop(),
          child: Text(
            'Back to Checkout',
            style: ElyraText.h3(
              size: 13,
              color: ElyraColors.textSecondary,
            ),
          ),
        ),
      ],
    );

    if (!isWide) {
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
                      child: Text(title, style: ElyraText.h2(size: 21)),
                    ),
                    ElyraPill(
                      label: methodPill,
                      bg: methodPillBg,
                      fg: methodPillFg,
                      fontSize: 12,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 7,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                receiptCard,
                const SizedBox(height: 20),
                sliderFooter,
              ],
            ),
          ),
        ),
      );
    }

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
                      wideTitle,
                      style: ElyraText.brand(size: 16.5, color: Colors.white),
                    ),
                  ),
                  ElyraPill(
                    label: methodPill,
                    bg: widePillBg,
                    fg: widePillFg,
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
            child: Column(
              children: [
                receiptCard,
                const SizedBox(height: 18),
                sliderFooter,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  final String label;
  final String value;
  final bool bold;

  const _MetaRow(this.label, this.value, {this.bold = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: ElyraText.body(size: 12, color: ElyraColors.textMuted),
        ),
        const Spacer(),
        Text(
          value,
          style: ElyraText.body(
            size: 12.5,
            weight: bold ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _BkRow extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final bool bold;

  const _BkRow(this.label, this.value, this.color, {this.bold = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: ElyraText.body(
            size: bold ? 13 : 12,
            weight: bold ? FontWeight.w700 : FontWeight.w400,
            color: color,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: ElyraText.body(
            size: bold ? 14 : 12.5,
            weight: FontWeight.w800,
            color: color,
          ),
        ),
      ],
    );
  }
}

typedef ReceiptConfirmScaffold = _ReceiptConfirmScaffold;
typedef BreakdownRow = _BkRow;
