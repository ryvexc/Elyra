import 'package:flutter/material.dart';
import '../../core/state/elyra_models.dart';
import '../../core/state/elyra_scope.dart';
import '../../core/theme/elyra_tokens.dart';
import '../../core/utils/formatters.dart';
import '../../shared/widgets/elyra_cards.dart';
import '../../shared/widgets/elyra_responsive.dart';
import '../../shared/widgets/elyra_sheet.dart';
import '../auth/staff_pin_screen.dart';
import '../owner/more/printers_devices_screen.dart';

/// Matches FigCraft `Staff - Profile & Lock` (12523).
class StaffProfileScreen extends StatelessWidget {
  const StaffProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final cashier = store.currentCashier;
    final isWide = ElyraBreakpoints.isWide(context);
    final onlinePrinters =
        store.devices.where((d) => d.connected && d.type.contains('Printer')).length;

    return ListView(
      padding: EdgeInsets.fromLTRB(
        isWide ? 24 : 18,
        isWide ? 20 : 12,
        isWide ? 24 : 18,
        28,
      ),
      children: [
        Text('Profile', style: ElyraText.h1(size: isWide ? 24 : 30)),
        const SizedBox(height: 16),
        ElyraCard(
          padding: const EdgeInsets.all(18),
          radius: ElyraRadii.xl,
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: ElyraColors.tealSoft,
                child: Text(
                  initialsOf(cashier.name),
                  style: ElyraText.h2(size: 18, color: ElyraColors.tealText),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(cashier.name, style: ElyraText.h2(size: 18)),
                    Text(
                      '${store.currentOutlet.name.split('·').first.trim()} · Counter 01 · ${cashier.shiftLabel}',
                      style: ElyraText.body(
                        size: 12,
                        color: ElyraColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              ElyraPill(
                label: cashier.role,
                bg: ElyraColors.tealSoft,
                fg: ElyraColors.tealText,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const ElyraSectionHeader(title: 'My Permissions'),
        const SizedBox(height: 8),
        ElyraCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          radius: ElyraRadii.xl,
          child: const Column(
            children: [
              _PermRow('Process Sales & Receipts', 'Allowed', true),
              Divider(),
              _PermRow('Apply Discounts & Vouchers', 'Allowed', true),
              Divider(),
              _PermRow('Issue Refunds & Void Orders', 'Owner Only', false),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const ElyraSectionHeader(title: 'Register Actions'),
        const SizedBox(height: 8),
        ElyraCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          radius: ElyraRadii.xl,
          child: Column(
            children: [
              _ActionRow(
                label: 'Printer & Hardware Status',
                trailingText: '$onlinePrinters Online',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const PrintersDevicesScreen(),
                  ),
                ),
              ),
              const Divider(),
              _ActionRow(
                label: 'Lock Register (PIN)',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const StaffPinScreen()),
                ),
              ),
              const Divider(),
              _ActionRow(
                label: 'Switch Staff Account',
                onTap: () => _showSwitchCashier(context),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        SizedBox(
          height: 52,
          child: Material(
            color: ElyraColors.dangerSoft,
            borderRadius: BorderRadius.circular(ElyraRadii.pill),
            child: InkWell(
              borderRadius: BorderRadius.circular(ElyraRadii.pill),
              onTap: () => store.setMode(AppMode.auth),
              child: Center(
                child: Text(
                  'End Shift & Sign Out',
                  style: ElyraText.h3(size: 14.5, color: ElyraColors.danger),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Center(
          child: TextButton(
            onPressed: () => store.setMode(AppMode.owner),
            child: Text(
              'Switch to Owner Dashboard',
              style: ElyraText.body(
                size: 12.5,
                weight: FontWeight.w600,
                color: ElyraColors.textMuted,
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _showSwitchCashier(BuildContext context) {
    final store = context.elyra;
    showElyraDrawer<void>(
      context: context,
      builder: (ctx) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Switch Staff Account', style: ElyraText.h2(size: 20)),
          const SizedBox(height: 12),
          for (final s in store.currentOutletStaff) ...[
            ElyraCard(
              onTap: () {
                store.setCashier(s.id);
                Navigator.of(ctx).pop();
              },
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: ElyraColors.tealSoft,
                    child: Text(
                      initialsOf(s.name),
                      style: ElyraText.h3(
                        size: 12,
                        color: ElyraColors.tealText,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(s.name, style: ElyraText.h3(size: 14)),
                        Text(
                          s.role,
                          style: ElyraText.body(
                            size: 11.5,
                            color: ElyraColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (s.id == store.selectedCashierId)
                    const Icon(
                      Icons.check_circle_rounded,
                      color: ElyraColors.teal,
                    ),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }
}

class _PermRow extends StatelessWidget {
  final String label;
  final String badge;
  final bool allowed;

  const _PermRow(this.label, this.badge, this.allowed);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Expanded(child: Text(label, style: ElyraText.h3(size: 13.5))),
          ElyraPill(
            label: badge,
            bg: allowed ? ElyraColors.tealSoft : ElyraColors.inputBg,
            fg: allowed ? ElyraColors.tealText : ElyraColors.textSecondary,
          ),
        ],
      ),
    );
  }
}

class _ActionRow extends StatelessWidget {
  final String label;
  final String? trailingText;
  final VoidCallback onTap;

  const _ActionRow({
    required this.label,
    this.trailingText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          children: [
            Expanded(child: Text(label, style: ElyraText.h3(size: 14))),
            if (trailingText != null) ...[
              Text(
                trailingText!,
                style: ElyraText.body(
                  size: 12.5,
                  color: ElyraColors.textMuted,
                ),
              ),
              const SizedBox(width: 4),
            ],
            const Icon(
              Icons.chevron_right_rounded,
              size: 19,
              color: ElyraColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}
