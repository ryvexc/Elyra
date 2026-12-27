import 'package:flutter/material.dart';
import '../../core/state/elyra_models.dart';
import '../../core/state/elyra_scope.dart';
import '../../core/theme/elyra_plan.dart';
import '../../core/theme/elyra_tokens.dart';
import '../../core/utils/formatters.dart';
import '../../shared/widgets/elyra_ambient_header.dart';
import '../../shared/widgets/elyra_brand_mark.dart';
import '../../shared/widgets/elyra_buttons.dart';
import '../../shared/widgets/elyra_cards.dart';
import '../../shared/widgets/elyra_responsive.dart';
import 'staff_confirm_card_screen.dart';
import 'staff_confirm_cash_screen.dart';
import 'staff_qris_screen.dart';

/// Matches FigCraft `Staff - Checkout & Payment` on Mobile (12295)
/// and Desktop/Tablet split layout on Wide Screen.
class StaffCheckoutScreen extends StatefulWidget {
  const StaffCheckoutScreen({super.key});

  @override
  State<StaffCheckoutScreen> createState() => _StaffCheckoutScreenState();
}

class _StaffCheckoutScreenState extends State<StaffCheckoutScreen> {
  final TextEditingController _customerCtrl = TextEditingController();
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _customerCtrl.text = context.elyra.customerNameDraft;
      _initialized = true;
    }
  }

  @override
  void dispose() {
    _customerCtrl.dispose();
    super.dispose();
  }

  void _proceed() {
    final store = context.elyra;
    store.setCustomerNameDraft(_customerCtrl.text);
    final Widget next = switch (store.selectedMethod) {
      PaymentMethod.cash => const StaffConfirmCashScreen(),
      PaymentMethod.debitCard => const StaffConfirmCardScreen(),
      PaymentMethod.qris => const StaffQrisScreen(),
    };
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => next));
  }

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final isWide = ElyraBreakpoints.isWide(context);
    final outletStaff = store.currentOutletStaff.isEmpty
        ? store.staffList
        : store.currentOutletStaff;

    final darkTotalCard = DecoratedBox(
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
            'Total Amount Due · ${store.cartItemCount} Items',
            style: ElyraText.body(size: 12, color: const Color(0xFFCCCCCC)),
          ),
          const SizedBox(height: 4),
          Text(
            formatRp(store.cartTotal),
            style: ElyraText.h1(
              size: isWide ? 34 : 30,
              color: isWide ? plan.accentOnDark : Colors.white,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Subtotal ${formatRp(store.cartSubtotal)} · Tax & Service ${formatRp(store.cartTaxAndService)}',
            style: ElyraText.body(size: 11.5, color: const Color(0xFFCCCCCC)),
          ),
        ],
      ),
      ),
    );

    final orderDetailsCard = ElyraCard(
      padding: const EdgeInsets.all(16),
      radius: ElyraRadii.xl,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Cashier · ${store.currentOutlet.name.split('·').first.trim()}',
            style: ElyraText.h3(size: 12.5),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: ElyraColors.surfaceMuted,
              borderRadius: BorderRadius.circular(ElyraRadii.md),
              border: Border.all(color: ElyraColors.border),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                isExpanded: true,
                value: outletStaff.any((s) => s.id == store.selectedCashierId)
                    ? store.selectedCashierId
                    : outletStaff.first.id,
                items: [
                  for (final s in outletStaff)
                    DropdownMenuItem(
                      value: s.id,
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 14,
                            backgroundColor: ElyraColors.tealSoft,
                            child: Text(
                              initialsOf(s.name),
                              style: ElyraText.body(
                                size: 10.5,
                                weight: FontWeight.w800,
                                color: ElyraColors.tealText,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              s.name,
                              style: ElyraText.h3(size: 13.5),
                            ),
                          ),
                          Text(
                            s.shiftLabel,
                            style: ElyraText.body(
                              size: 12,
                              color: ElyraColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
                onChanged: (v) {
                  if (v != null) store.setCashier(v);
                },
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 14),
            child: Divider(),
          ),
          RichText(
            text: TextSpan(
              style: ElyraText.h3(size: 12.5),
              children: [
                const TextSpan(text: 'Customer Name '),
                TextSpan(
                  text: '(Optional)',
                  style: ElyraText.body(
                    size: 12,
                    color: ElyraColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _customerCtrl,
            decoration: const InputDecoration(hintText: 'e.g., Budi Santoso'),
          ),
        ],
      ),
    );

    final methodRow = Row(
      children: [
        for (final method in PaymentMethod.values) ...[
          Expanded(
            child: _MethodTile(
              method: method,
              selected: store.selectedMethod == method,
              plan: plan,
              compact: !isWide,
              onTap: () => store.setPaymentMethod(method),
            ),
          ),
          if (method != PaymentMethod.debitCard) const SizedBox(width: 10),
        ],
      ],
    );

    final cashTenderCard = store.selectedMethod != PaymentMethod.cash
        ? const SizedBox.shrink()
        : ElyraCard(
            padding: const EdgeInsets.all(16),
            radius: ElyraRadii.xl,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Cash Received', style: ElyraText.h3(size: 12.5)),
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: ElyraColors.surfaceMuted,
                    borderRadius: BorderRadius.circular(ElyraRadii.md),
                    border: Border.all(color: ElyraColors.border),
                  ),
                  child: Text(
                    formatRp(store.cashReceived),
                    style: ElyraText.h1(size: 22),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    for (final amt in [
                      store.cartTotal,
                      100000,
                      150000,
                      200000,
                    ]) ...[
                      Expanded(
                        child: _PresetChip(
                          label: amt == store.cartTotal
                              ? 'Exact'
                              : '${(amt / 1000).round()}K',
                          selected: store.cashReceived == amt,
                          plan: plan,
                          onTap: () => store.setCashReceived(amt),
                        ),
                      ),
                      if (amt != 200000) const SizedBox(width: 8),
                    ],
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: ElyraColors.tealSoft,
                    borderRadius: BorderRadius.circular(ElyraRadii.md),
                  ),
                  child: Row(
                    children: [
                      Text(
                        'Change Due',
                        style: ElyraText.h3(
                          size: 13.5,
                          color: ElyraColors.tealText,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        formatRp(store.cashChangeDue),
                        style: ElyraText.h2(
                          size: 18,
                          color: ElyraColors.tealText,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );

    if (!isWide) {
      // Exact Mobile FigCraft 12295 layout
      return Scaffold(
        body: ElyraAmbientBackdrop(
          plan: plan,
          child: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 28),
              children: [
                Row(
                  children: [
                    ElyraCircleBackButton(
                      onTap: () => Navigator.of(context).maybePop(),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text('Checkout', style: ElyraText.h2(size: 22)),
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
                darkTotalCard,
                const SizedBox(height: 18),
                const ElyraSectionHeader(title: 'Order Details'),
                const SizedBox(height: 8),
                orderDetailsCard,
                const SizedBox(height: 18),
                const ElyraSectionHeader(title: 'Payment Method'),
                const SizedBox(height: 8),
                methodRow,
                const SizedBox(height: 14),
                cashTenderCard,
                const SizedBox(height: 20),
                ElyraPrimaryButton.plan(
                  plan: plan,
                  label: 'Review & Pay · ${formatRp(store.cartTotal)}',
                  height: 54,
                  onPressed: _proceed,
                ),
              ],
            ),
          ),
        ),
      );
    }

    // Wide Screen dark top bar split layout matching Desktop/Tablet FigCraft
    return Scaffold(
      backgroundColor: ElyraColors.bg,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(66),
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
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Checkout & Payment',
                          style: ElyraText.brand(
                            size: 16.5,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Order ${store.currentOrderCode} · Dine-in · Table 04 · ${store.cartItemCount} Items',
                          style: ElyraText.body(
                            size: 11,
                            color: const Color(0xFFCCCCCC),
                          ),
                        ),
                      ],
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
                      '← Register',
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: ElyraContentMaxWidth(
          maxWidth: 1280,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    orderDetailsCard,
                    const SizedBox(height: 16),
                    const ElyraSectionHeader(title: 'Payment Method (3)'),
                    const SizedBox(height: 10),
                    methodRow,
                    const SizedBox(height: 16),
                    cashTenderCard,
                  ],
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                flex: 8,
                child: ElyraCard(
                  padding: const EdgeInsets.all(22),
                  radius: ElyraRadii.xl,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      darkTotalCard,
                      const SizedBox(height: 18),
                      ElyraSectionHeader(
                        title: 'Order Items (${store.cartItemCount})',
                      ),
                      const SizedBox(height: 10),
                      for (final item in store.cart) ...[
                        ElyraCard(
                          padding: const EdgeInsets.all(12),
                          color: ElyraColors.surfaceMuted,
                          borderColor: ElyraColors.borderSoft,
                          radius: ElyraRadii.md,
                          child: Row(
                            children: [
                              Container(
                                width: 34,
                                height: 34,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: plan.accentSoft,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  '${item.quantity}×',
                                  style: ElyraText.body(
                                    size: 12,
                                    weight: FontWeight.w800,
                                    color: plan.accentText,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.product.name,
                                      style: ElyraText.h3(size: 13.5),
                                    ),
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
                        const SizedBox(height: 8),
                      ],
                      const SizedBox(height: 18),
                      ElyraPrimaryButton.plan(
                        plan: plan,
                        label: 'Review & Pay · ${formatRp(store.cartTotal)}',
                        trailingIcon: Icons.arrow_forward_rounded,
                        onPressed: _proceed,
                      ),
                    ],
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

class _MethodTile extends StatelessWidget {
  final PaymentMethod method;
  final bool selected;
  final ElyraPlan plan;
  final bool compact;
  final VoidCallback onTap;

  const _MethodTile({
    required this.method,
    required this.selected,
    required this.plan,
    required this.compact,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final (badgeBg, badgeFg, icon) = switch (method) {
      PaymentMethod.cash => (
          plan.accentSoft,
          plan.accent,
          Icons.payments_rounded,
        ),
      PaymentMethod.qris => (
          ElyraColors.tealSoft,
          ElyraColors.tealText,
          Icons.qr_code_2_rounded,
        ),
      PaymentMethod.debitCard => (
          ElyraColors.plumSoft,
          ElyraColors.plum,
          Icons.credit_card_rounded,
        ),
    };
    return ElyraCard(
      onTap: onTap,
      padding: EdgeInsets.symmetric(
        horizontal: 8,
        vertical: compact ? 14 : 18,
      ),
      color: ElyraColors.surface,
      borderColor: selected ? plan.accent : ElyraColors.border,
      borderWidth: selected ? 1.8 : 1,
      radius: 18,
      child: Stack(
        children: [
          if (selected)
            Positioned(
              right: 2,
              top: -4,
              child: Container(
                width: 18,
                height: 18,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: plan.accent,
                  shape: BoxShape.circle,
                ),
                child: Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: plan.onAccent,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: badgeBg,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(icon, size: 22, color: badgeFg),
                ),
                const SizedBox(height: 10),
                Text(
                  method.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: ElyraText.h3(size: 13),
                ),
                if (!compact) ...[
                  const SizedBox(height: 3),
                  Text(
                    selected ? 'Selected' : method.checkoutHint,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: ElyraText.body(
                      size: 10.5,
                      color: selected
                          ? plan.accentText
                          : ElyraColors.textMuted,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PresetChip extends StatelessWidget {
  final String label;
  final bool selected;
  final ElyraPlan plan;
  final VoidCallback onTap;

  const _PresetChip({
    required this.label,
    required this.selected,
    required this.plan,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ElyraCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(vertical: 8),
      color: selected ? plan.accentTint : ElyraColors.surface,
      borderColor: selected ? plan.accent : ElyraColors.border,
      borderWidth: selected ? 1.5 : 1,
      radius: ElyraRadii.pill,
      child: Center(
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: ElyraText.body(
            size: 12,
            weight: FontWeight.w700,
            color: selected ? plan.accentText : ElyraColors.textPrimary,
          ),
        ),
      ),
    );
  }
}
