import 'package:flutter/material.dart';
import '../../core/state/elyra_scope.dart';
import '../../core/theme/elyra_plan.dart';
import '../../core/theme/elyra_tokens.dart';
import '../../core/utils/formatters.dart';
import '../../shared/widgets/elyra_brand_mark.dart';
import '../../shared/widgets/elyra_buttons.dart';
import '../../shared/widgets/elyra_cards.dart';
import '../../shared/widgets/elyra_responsive.dart';

/// Matches FigCraft `Staff - Shift Summary` (12477) and `Staff - Shift Open` (12170).
class StaffShiftSummaryScreen extends StatefulWidget {
  const StaffShiftSummaryScreen({super.key});

  @override
  State<StaffShiftSummaryScreen> createState() =>
      _StaffShiftSummaryScreenState();
}

class _StaffShiftSummaryScreenState extends State<StaffShiftSummaryScreen> {
  int _selectedFloat = 500000;

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final isWide = ElyraBreakpoints.isWide(context);

    if (!store.shiftOpened) {
      return ListView(
        padding: EdgeInsets.fromLTRB(
          isWide ? 24 : 18,
          isWide ? 20 : 12,
          isWide ? 24 : 18,
          28,
        ),
        children: [
          Row(
            children: [
              ElyraBrandMark(
                size: 34,
                radius: 10,
                background: ElyraColors.dark,
                letterColor: plan.accentOnDark,
              ),
              const SizedBox(width: 8),
              Text('Elyra', style: ElyraText.h2(size: 18)),
              const SizedBox(width: 6),
              ElyraPill(
                label: 'STAFF',
                bg: plan.accentSoft,
                fg: plan.accentText,
                fontSize: 10,
              ),
              const Spacer(),
              Text(
                '${store.currentOutlet.name.split('·').first.trim()} · C01',
                style: ElyraText.body(
                  size: 12,
                  color: ElyraColors.textSecondary,
                  weight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ElyraCard(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 23,
                  backgroundColor: ElyraColors.tealSoft,
                  child: Text(
                    initialsOf(store.currentCashier.name),
                    style: ElyraText.h3(
                      size: 14,
                      color: ElyraColors.tealText,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Good morning, ${store.currentCashier.role}',
                        style: ElyraText.body(
                          size: 11.5,
                          color: ElyraColors.textMuted,
                        ),
                      ),
                      Text(
                        store.currentCashier.name,
                        style: ElyraText.h2(size: 17),
                      ),
                    ],
                  ),
                ),
                ElyraPill(
                  label: store.currentCashier.shiftLabel,
                  bg: plan.accentSoft,
                  fg: plan.accentText,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: ElyraColors.dark,
              borderRadius: BorderRadius.circular(ElyraRadii.xl),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Opening Cash Float (Drawer)',
                  style: ElyraText.body(
                    size: 12,
                    color: const Color(0xFFCCCCCC),
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2D3037),
                    borderRadius: BorderRadius.circular(ElyraRadii.md),
                    border: Border.all(color: plan.accentOnDark, width: 1.5),
                  ),
                  child: Text(
                    formatRp(_selectedFloat),
                    style: ElyraText.h1(size: 26, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    for (final amt in const [
                      200000,
                      300000,
                      500000,
                      1000000,
                    ]) ...[
                      Expanded(
                        child: Material(
                          color: _selectedFloat == amt
                              ? plan.accent
                              : ElyraColors.darkElevated,
                          borderRadius: BorderRadius.circular(ElyraRadii.pill),
                          child: InkWell(
                            borderRadius:
                                BorderRadius.circular(ElyraRadii.pill),
                            onTap: () => setState(() => _selectedFloat = amt),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 9),
                              child: Text(
                                amt == 1000000
                                    ? '1M'
                                    : '${amt ~/ 1000}K',
                                textAlign: TextAlign.center,
                                style: ElyraText.body(
                                  size: 12,
                                  weight: FontWeight.w700,
                                  color: _selectedFloat == amt
                                      ? plan.onAccent
                                      : Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      if (amt != 1000000) const SizedBox(width: 8),
                    ],
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'Count physical bills before starting register shift',
                  style: ElyraText.body(
                    size: 11.5,
                    color: const Color(0xFFBBBBBB),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const ElyraSectionHeader(title: 'Register Checklist'),
          const SizedBox(height: 8),
          ElyraCard(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: const Column(
              children: [
                _CheckRow('Receipt Printer (TM-T82X)', 'Online'),
                Divider(),
                _CheckRow('Barcode Scanner 2D', 'Online'),
                Divider(),
                _CheckRow('Cash Drawer (RJ-11)', 'Ready'),
              ],
            ),
          ),
          const SizedBox(height: 24),
          ElyraPrimaryButton.plan(
            plan: plan,
            label: 'Start Shift & Open Register',
            trailingIcon: Icons.arrow_forward_rounded,
            height: 54,
            onPressed: () => store.openShift(_selectedFloat),
          ),
        ],
      );
    }

    // Active Shift Summary (12477)
    return ListView(
      padding: EdgeInsets.fromLTRB(
        isWide ? 24 : 18,
        isWide ? 20 : 12,
        isWide ? 24 : 18,
        28,
      ),
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('My Shift', style: ElyraText.h1(size: isWide ? 24 : 30)),
                  Text(
                    'Shift #05 · Started 08:00 AM',
                    style: ElyraText.body(
                      size: 12.5,
                      color: ElyraColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            const ElyraPill(
              label: 'Active',
              bg: ElyraColors.tealSoft,
              fg: ElyraColors.tealText,
              fontSize: 12,
              padding: EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: ElyraColors.dark,
            borderRadius: BorderRadius.circular(ElyraRadii.xl),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Expected Cash in Drawer',
                style: ElyraText.body(
                  size: 12.5,
                  color: const Color(0xFFCCCCCC),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                formatRp(store.openingFloat + 845000),
                style: ElyraText.h1(size: 32, color: Colors.white),
              ),
              const SizedBox(height: 8),
              ElyraDotText(
                text: 'Float ${formatRp(store.openingFloat)} + Cash Sales Rp 845.000',
                dotColor: ElyraColors.teal,
                textColor: ElyraColors.teal,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const ElyraSectionHeader(title: 'Shift Breakdown'),
        const SizedBox(height: 8),
        ElyraCard(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
          radius: ElyraRadii.xl,
          child: const Column(
            children: [
              _ShiftRow('Orders Completed', '15 orders'),
              Divider(),
              _ShiftRow('Cash Sales', 'Rp 845.000'),
              Divider(),
              _ShiftRow('QRIS & Card Sales', 'Rp 620.000'),
              Divider(),
              _ShiftRow(
                'Total Shift Revenue',
                'Rp 1.465.000',
                valueColor: ElyraColors.tealText,
                labelColor: ElyraColors.tealText,
                bold: true,
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        ElyraOutlineButton(
          label: 'Cash In / Out Log',
          height: 50,
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('No manual cash-in/out entries yet.'),
              ),
            );
          },
        ),
        const SizedBox(height: 12),
        ElyraPrimaryButton.dark(
          label: 'Close Shift & Handover',
          height: 54,
          onPressed: () {
            store.closeShift();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Shift #05 closed. Handover summary ready.'),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _CheckRow extends StatelessWidget {
  final String label;
  final String status;

  const _CheckRow(this.label, this.status);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Expanded(child: Text(label, style: ElyraText.h3(size: 13.5))),
          ElyraPill(
            label: status,
            bg: ElyraColors.tealSoft,
            fg: ElyraColors.tealText,
          ),
        ],
      ),
    );
  }
}

class _ShiftRow extends StatelessWidget {
  final String label;
  final String value;
  final Color labelColor;
  final Color valueColor;
  final bool bold;

  const _ShiftRow(
    this.label,
    this.value, {
    this.labelColor = ElyraColors.textPrimary,
    this.valueColor = ElyraColors.textPrimary,
    this.bold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Text(
            label,
            style: ElyraText.body(
              size: 13.5,
              weight: bold ? FontWeight.w700 : FontWeight.w600,
              color: labelColor,
            ),
          ),
          const Spacer(),
          Text(value, style: ElyraText.h3(size: 14, color: valueColor)),
        ],
      ),
    );
  }
}
