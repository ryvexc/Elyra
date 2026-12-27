import 'package:flutter/material.dart';
import '../../../core/state/elyra_scope.dart';
import '../../../core/theme/elyra_plan.dart';
import '../../../core/theme/elyra_tokens.dart';
import '../../../shared/widgets/elyra_brand_mark.dart';
import '../../../shared/widgets/elyra_cards.dart';
import '../../../shared/widgets/elyra_figcraft_vectors.dart';
import '../../../shared/widgets/elyra_icons.dart';
import '../../../shared/widgets/elyra_responsive.dart';
import '../../upgrade/upgrade_plan_screen.dart';
import 'attendance_admin_screen.dart';
import 'help_backup_screen.dart';
import 'outlets_screen.dart';
import 'payment_methods_screen.dart';
import 'printers_devices_screen.dart';
import 'settings_screen.dart';
import 'staff_list_screen.dart';
import 'subscription_history_screen.dart';
import 'taxes_discounts_screen.dart';

/// Matches FigCraft Frames `More` (1086), `More - PRO PLAN` (1713),
/// and `More - LITE PLAN` (3466) pixel-for-pixel (no `More` title;
/// `Profile Header Row` at y=56, 16px → `Plan Status Card` y=118,
/// 20px → `OPERATIONAL` y=282, 8px → card y=304,
/// 20px → `PAYMENT & SETTINGS` y=527, 8px → card y=549).
class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final isWide = ElyraBreakpoints.isWide(context);
    final activeOutlets = plan.supportsMultiOutlet ? store.outlets.length : 1;

    final (planSub, badgeLabel, badgeFg, bannerBg, bannerFg, bannerText) =
        switch (plan) {
      ElyraPlan.standard => (
          'Active plan · Dec 2026',
          'Upgrade',
          const Color(0xFF9A3412),
          ElyraColors.plumSoft,
          const Color(0xFF4A2B3A),
          'Next billing Rp 25.000 · 1 Jan 2027 (Upgrade anytime)',
        ),
      ElyraPlan.pro => (
          'Active plan · Dec 2026',
          'Active',
          const Color(0xFF6D3351),
          ElyraColors.plumSoft,
          const Color(0xFF4A2B3A),
          'Next billing Rp 100.000 · 1 Jan 2027 (All features unlocked)',
        ),
      ElyraPlan.lite => (
          'Free forever · No expiry',
          'Free',
          const Color(0xFF0B5E58),
          ElyraColors.tealSoft,
          const Color(0xFF0D4F4A),
          'Free forever — upgrade to Standard or Pro anytime.',
        ),
    };

    final planSuffixColor = switch (plan) {
      ElyraPlan.standard => const Color(0xFFB45309),
      ElyraPlan.pro => ElyraColors.plum,
      ElyraPlan.lite => ElyraColors.tealText,
    };

    final shieldColor = switch (plan) {
      ElyraPlan.standard => ElyraColors.amber,
      ElyraPlan.pro => const Color(0xFFD69BB6),
      ElyraPlan.lite => const Color(0xFF5EEAD4),
    };

    return ListView(
      padding: EdgeInsets.fromLTRB(
        isWide ? 24 : 16,
        isWide ? 20 : elyraDesignTop(context) + 6, // y=56
        isWide ? 24 : 16,
        22,
      ),
      children: [
        // Profile Header Row (1099): h=46
        InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const SettingsScreen()),
          ),
          child: SizedBox(
            height: 46,
            child: Row(
              children: [
                DecoratedBox(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x0F000000),
                        offset: Offset(0, 3),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: plan.accentSoft,
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.asset(
                      plan.mascotAsset,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        store.ownerName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: ElyraText.body(
                          size: 16,
                          weight: FontWeight.w700,
                          color: ElyraColors.textPrimary,
                          height: 20 / 16,
                        ),
                      ),
                      const SizedBox(height: 1),
                      Text(
                        store.ownerEmail,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: ElyraText.body(
                          size: 12,
                          color: ElyraColors.textBodyMuted,
                          height: 15 / 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(right: 8.5),
                  child: ElyraVector(
                    ref: 17,
                    width: 5.5,
                    height: 11,
                    strokeColor: ElyraColors.textSecondary,
                    strokeWidth: 2.0,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16), // 102 → 118
        // Plan Status Card (1104): 370×144, cr=24
        SizedBox(
          height: 144,
          child: ElyraCard(
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const SubscriptionHistoryScreen(),
              ),
            ),
            padding: EdgeInsets.zero,
            radius: 24,
            shadows: const [
              BoxShadow(
                color: Color(0x0F000000),
                offset: Offset(0, 5),
                blurRadius: 16,
              ),
            ],
            child: Stack(
              children: [
                Positioned(
                  left: 14,
                  top: 12,
                  child: ElyraBrandMark(
                    size: 38,
                    radius: 12,
                    background: ElyraColors.dark,
                    letterColor: shieldColor,
                  ),
                ),
                Positioned(
                  left: 62,
                  top: 13,
                  child: Text(
                    planSub,
                    style: ElyraText.body(
                      size: 11,
                      weight: FontWeight.w500,
                      color: ElyraColors.textBodyMuted,
                      height: 14 / 11,
                    ),
                  ),
                ),
                Positioned(
                  left: 62,
                  top: 29,
                  child: RichText(
                    text: TextSpan(
                      style: ElyraText.body(
                        size: 15.5,
                        weight: FontWeight.w700,
                        color: ElyraColors.textPrimary,
                        height: 19 / 15.5,
                      ),
                      children: [
                        const TextSpan(text: 'Elyra '),
                        TextSpan(
                          text: plan.shortLabel,
                          style: TextStyle(color: planSuffixColor),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  right: 16,
                  top: 17,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const UpgradePlanScreen(),
                      ),
                    ),
                    child: Container(
                      width: 74,
                      height: 28,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: plan.accentSoft,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        badgeLabel,
                        style: ElyraText.body(
                          size: 11.5,
                          weight: FontWeight.w600,
                          color: badgeFg,
                          height: 1,
                        ),
                      ),
                    ),
                  ),
                ),
                // Quota row (y=60)
                const Positioned(
                  left: 16,
                  top: 60,
                  child: ElyraMoreMenuGlyph(
                    kind: ElyraMoreGlyphKind.quotaReceipt,
                  ),
                ),
                Positioned(
                  left: 54,
                  top: 63,
                  child: Text(
                    '$activeOutlets/${plan.maxOutlets}',
                    style: ElyraText.h1(
                      size: 17,
                      letterSpacing: 0,
                      height: 21 / 17,
                    ),
                  ),
                ),
                Positioned(
                  left: 88,
                  top: 61,
                  child: Text(
                    plan == ElyraPlan.lite
                        ? 'Outlet\nActive'
                        : 'Merchant\nOperated',
                    style: ElyraText.body(
                      size: 11,
                      color: ElyraColors.textBodyMuted,
                      height: 14 / 11,
                    ),
                  ),
                ),
                const Positioned(
                  left: 184,
                  top: 60,
                  child: SizedBox(
                    width: 1,
                    height: 30,
                    child: ColoredBox(color: Color(0xFFEAEAEF)),
                  ),
                ),
                Positioned(
                  left: 200,
                  top: 60,
                  child: ElyraMoreMenuGlyph(
                    kind: ElyraMoreGlyphKind.quotaStaff,
                    plan: plan,
                  ),
                ),
                Positioned(
                  left: 238,
                  top: 63,
                  child: Text(
                    '${plan == ElyraPlan.lite ? 1 : store.staffList.length}/${plan.maxStaff}',
                    style: ElyraText.h1(
                      size: 17,
                      letterSpacing: 0,
                      height: 21 / 17,
                    ),
                  ),
                ),
                Positioned(
                  left: 279,
                  top: 61,
                  child: Text(
                    'staff\naccounts',
                    style: ElyraText.body(
                      size: 11,
                      color: ElyraColors.textBodyMuted,
                      height: 14 / 11,
                    ),
                  ),
                ),
                // Billing Notice Banner (y=98, h=34)
                Positioned(
                  left: 14,
                  right: 14,
                  top: 98,
                  child: Container(
                    height: 34,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    alignment: Alignment.centerLeft,
                    decoration: BoxDecoration(
                      color: bannerBg,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      bannerText,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: ElyraText.body(
                        size: 10.8,
                        color: bannerFg,
                        height: 16 / 10.8,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20), // 262 → 282
        Padding(
          padding: const EdgeInsets.only(left: 8),
          child: SizedBox(
            height: 14,
            child: Text(
              'OPERATIONAL',
              style: ElyraText.body(
                size: 10.5,
                weight: FontWeight.w700,
                color: ElyraColors.textBodyMuted,
                height: 14 / 10.5,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8), // 296 → 304
        ElyraCard(
          radius: 20,
          padding: const EdgeInsets.symmetric(vertical: 4),
          shadows: const [
            BoxShadow(
              color: Color(0x0F000000),
              offset: Offset(0, 4),
              blurRadius: 14,
            ),
          ],
          child: Column(
            children: [
              _MoreTile(
                glyph: ElyraMoreMenuGlyph(
                  kind: ElyraMoreGlyphKind.outlets,
                  plan: plan,
                ),
                title: 'Outlets & Counters',
                subtitle: 'Manage branches, tables & registers',
                onTap: () => _open(context, const OutletsScreen()),
              ),
              const _MenuSep(),
              _MoreTile(
                glyph: ElyraMoreMenuGlyph(
                  kind: ElyraMoreGlyphKind.staff,
                  plan: plan,
                ),
                title: 'Staff & Roles',
                subtitle: 'Cashiers, shift PINs & permissions',
                onTap: () => _open(context, const StaffListScreen()),
              ),
              const _MenuSep(),
              _MoreTile(
                glyph: ElyraMoreMenuGlyph(
                  kind: ElyraMoreGlyphKind.attendance,
                  plan: plan,
                ),
                title: 'Staff Attendance (Absensi)',
                subtitle: 'Daily clock-in photos & history log',
                requiredPlan: plan.supportsAttendance ? null : ElyraPlan.pro,
                onTap: () => _open(context, const AttendanceAdminScreen()),
              ),
              const _MenuSep(),
              _MoreTile(
                glyph: ElyraMoreMenuGlyph(
                  kind: ElyraMoreGlyphKind.printers,
                  plan: plan,
                ),
                title: 'Printers & Devices',
                subtitle: 'Thermal receipt, scanner & drawer',
                onTap: () => _open(context, const PrintersDevicesScreen()),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20), // 507 → 527
        Padding(
          padding: const EdgeInsets.only(left: 8),
          child: SizedBox(
            height: 14,
            child: Text(
              'PAYMENT & SETTINGS',
              style: ElyraText.body(
                size: 10.5,
                weight: FontWeight.w700,
                color: ElyraColors.textBodyMuted,
                height: 14 / 10.5,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8), // 541 → 549
        ElyraCard(
          radius: 20,
          padding: const EdgeInsets.symmetric(vertical: 4),
          shadows: const [
            BoxShadow(
              color: Color(0x0F000000),
              offset: Offset(0, 4),
              blurRadius: 14,
            ),
          ],
          child: Column(
            children: [
              _MoreTile(
                glyph: ElyraMoreMenuGlyph(
                  kind: ElyraMoreGlyphKind.payments,
                  plan: plan,
                ),
                title: 'Payment Methods',
                subtitle: 'Cash, QRIS & Bank Card / EDC setup',
                onTap: () => _open(context, const PaymentMethodsScreen()),
              ),
              const _MenuSep(),
              _MoreTile(
                glyph: ElyraMoreMenuGlyph(
                  kind: ElyraMoreGlyphKind.taxes,
                  plan: plan,
                ),
                title: 'Taxes & Discounts',
                subtitle: 'PPN, service charge & promo rules',
                requiredPlan:
                    plan.supportsTaxesDiscounts ? null : ElyraPlan.standard,
                onTap: () => _open(context, const TaxesDiscountsScreen()),
              ),
              const _MenuSep(),
              _MoreTile(
                glyph: ElyraMoreMenuGlyph(
                  kind: ElyraMoreGlyphKind.help,
                  plan: plan,
                ),
                title: 'Help & Backup',
                subtitle: 'Cloud sync, receipts & POS support',
                onTap: () => _open(context, const HelpBackupScreen()),
              ),
              const _MenuSep(),
              _MoreTile(
                glyph: ElyraMoreMenuGlyph(
                  kind: ElyraMoreGlyphKind.settings,
                  plan: plan,
                ),
                title: 'Settings',
                subtitle: 'App language, security & account',
                onTap: () => _open(context, const SettingsScreen()),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _open(BuildContext context, Widget page) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }
}

class _MenuSep extends StatelessWidget {
  const _MenuSep();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1,
      margin: const EdgeInsets.only(left: 60, right: 16),
      color: const Color(0xFFF2F2F5),
    );
  }
}

class _MoreTile extends StatelessWidget {
  final Widget glyph;
  final String title;
  final String subtitle;
  final ElyraPlan? requiredPlan;
  final VoidCallback onTap;

  const _MoreTile({
    required this.glyph,
    required this.title,
    required this.subtitle,
    this.requiredPlan,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final locked = requiredPlan != null;
    final fade = locked ? 0.55 : 1.0;

    return InkWell(
      onTap: onTap,
      child: SizedBox(
        height: 48,
        child: Padding(
          padding: const EdgeInsets.only(left: 14, right: 17),
          child: Row(
            children: [
              Opacity(opacity: fade, child: glyph),
              const SizedBox(width: 12),
              Expanded(
                child: Opacity(
                  opacity: fade,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: ElyraText.body(
                          size: 13.5,
                          weight: FontWeight.w700,
                          color: ElyraColors.textPrimary,
                          height: 16 / 13.5,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: ElyraText.body(
                          size: 11,
                          color: ElyraColors.textBodyMuted,
                          height: 14 / 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (locked) ...[
                const SizedBox(width: 6),
                _MorePlanLockBadge(requiredPlan: requiredPlan!),
                const SizedBox(width: 12),
              ] else
                const SizedBox(width: 8),
              Opacity(
                opacity: fade,
                child: const ElyraChevronRight(
                  color: Color(0xFF8E8E93),
                  height: 10,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Exact FigCraft `Badge PRO` (`14131`, `40×20`, `#F5EDF1`, `#D69BB6` stroke, `#7E4560 9.5px`)
/// and `Badge STANDARD` (`14135`, `68×20`, `#FFF4DC`, `#FDB026` stroke, `#9A3412 9px`).
class _MorePlanLockBadge extends StatelessWidget {
  final ElyraPlan requiredPlan;

  const _MorePlanLockBadge({required this.requiredPlan});

  @override
  Widget build(BuildContext context) {
    final isPro = requiredPlan == ElyraPlan.pro;
    return Container(
      width: isPro ? 40 : 68,
      height: 20,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isPro ? ElyraColors.plumSoft : ElyraColors.amberSoft,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isPro ? const Color(0xFFD69BB6) : ElyraColors.amber,
        ),
      ),
      child: Text(
        isPro ? 'PRO' : 'STANDARD',
        style: ElyraText.body(
          size: isPro ? 9.5 : 9.0,
          weight: FontWeight.w700,
          color: isPro ? ElyraColors.plum : const Color(0xFF9A3412),
          height: 1,
        ),
      ),
    );
  }
}
