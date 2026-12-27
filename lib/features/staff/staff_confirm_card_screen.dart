import 'package:flutter/material.dart';
import '../../core/state/elyra_scope.dart';
import '../../core/theme/elyra_tokens.dart';
import 'staff_confirm_cash_screen.dart';
import 'staff_payment_success_screen.dart';

/// Matches FigCraft `Staff - Payment Confirm - Debit/Card` (12683).
class StaffConfirmCardScreen extends StatelessWidget {
  const StaffConfirmCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final customer = store.customerNameDraft.trim().isEmpty
        ? 'Budi Santoso'
        : store.customerNameDraft.trim();

    return ReceiptConfirmScaffold(
      title: 'Confirm Payment',
      wideTitle: 'Confirm Payment · Debit / Card',
      methodPill: 'Debit / Card',
      methodPillBg: ElyraColors.plumSoft,
      methodPillFg: ElyraColors.plum,
      widePillBg: ElyraColors.plum,
      widePillFg: Colors.white,
      customerName: customer,
      helperText: 'Confirm EDC slip is approved before sliding',
      breakdownBox: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: ElyraColors.plumSoft,
          borderRadius: BorderRadius.circular(ElyraRadii.md),
          border: Border.all(color: ElyraColors.plum.withValues(alpha: 0.35)),
        ),
        child: Column(
          children: [
            const BreakdownRow(
              'Payment Method',
              'Debit / Card',
              ElyraColors.plum,
            ),
            const SizedBox(height: 8),
            BreakdownRow(
              'EDC Terminal',
              store.edcTerminalName,
              ElyraColors.plum,
            ),
            const SizedBox(height: 8),
            BreakdownRow(
              'Card / Approval',
              '•••• 4821 · ${store.edcLastApproval}',
              ElyraColors.plum,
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
