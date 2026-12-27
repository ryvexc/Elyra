import 'package:flutter/material.dart';
import '../../../core/state/elyra_scope.dart';
import '../../../core/theme/elyra_plan.dart';
import '../../../core/theme/elyra_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/elyra_ambient_header.dart';
import '../../../shared/widgets/elyra_buttons.dart';
import '../../../shared/widgets/elyra_cards.dart';
import '../../../shared/widgets/elyra_empty_locked.dart';
import '../../../shared/widgets/elyra_responsive.dart';
import '../../upgrade/upgrade_plan_screen.dart';

/// Matches FigCraft Frame `More - Absensi Clicked - PRO PLAN` (13724).
class AttendanceAdminScreen extends StatelessWidget {
  const AttendanceAdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final outletStaff = store.currentOutletStaff;
    final presentCount = outletStaff.where((s) => s.isClockedIn).length;

    return Scaffold(
      backgroundColor: ElyraColors.bg,
      body: ElyraAmbientBackdrop(
        plan: plan,
        child: Column(
          children: [
            ElyraSubPageAppBar(
              title: 'Staff Attendance',
              actions: [
                if (plan.supportsAttendance)
                  ElyraPill(
                    label: 'History',
                    bg: plan.accentSoft,
                    fg: plan.accentText,
                    fontSize: 11.5,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                  ),
              ],
            ),
            Expanded(
              child: ElyraContentMaxWidth(
                maxWidth: 820,
                child: !plan.supportsAttendance
                    ? Padding(
                        padding: const EdgeInsets.all(20),
                        child: Center(
                          child: ElyraLockedFeatureCard(
                            requiredPlan: ElyraPlan.pro,
                            featureTitle: 'Unlock Staff Attendance',
                            description:
                                'Multi-staff clock-in selfies, GPS timestamps, and full attendance history logs are available on Elyra Pro.',
                            onUpgrade: () => Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const UpgradePlanScreen(),
                              ),
                            ),
                          ),
                        ),
                      )
                    : ListView(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                        children: [
                          Row(
                            children: [
                              ElyraCard(
                                radius: ElyraRadii.pill,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 8,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      store.currentOutlet.name
                                          .split('·')
                                          .first
                                          .trim(),
                                      style: ElyraText.h3(size: 12.5),
                                    ),
                                    const SizedBox(width: 4),
                                    const Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      size: 17,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 10),
                              ElyraCard(
                                radius: ElyraRadii.pill,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 8,
                                ),
                                child: Text(
                                  'Sun, 27 Dec 2026',
                                  style: ElyraText.h3(size: 12.5),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          // Dark Live Attendance Card matching FigCraft 13724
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
                                    'TODAY · SHIFT #05 · LIVE ATTENDANCE',
                                    style: ElyraText.label(
                                      size: 10.5,
                                      color: const Color(0xFFB0B3B8),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    '$presentCount / ${outletStaff.length} Staff Present',
                                    style: ElyraText.h1(
                                      size: 23,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Wrap(
                                    spacing: 18,
                                    children: [
                                      ElyraDotText(
                                        text: '$presentCount On Time',
                                        dotColor: ElyraColors.teal,
                                        textColor: const Color(0xFF5EEAD4),
                                        fontSize: 12,
                                      ),
                                      const ElyraDotText(
                                        text: '0 Late',
                                        dotColor: ElyraColors.plumOnDark,
                                        textColor: ElyraColors.plumOnDark,
                                        fontSize: 12,
                                      ),
                                      ElyraDotText(
                                        text:
                                            '${outletStaff.length - presentCount} Absent',
                                        dotColor: const Color(0xFF6B7280),
                                        textColor: const Color(0xFF9CA3AF),
                                        fontSize: 12,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 18),
                          Row(
                            children: [
                              const Expanded(
                                child: ElyraSectionHeader(
                                  title: "Today's Records",
                                ),
                              ),
                              Text(
                                'Tap row to inspect photo',
                                style: ElyraText.body(
                                  size: 11.5,
                                  color: ElyraColors.textMuted,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          for (final log in store.attendanceLogs) ...[
                            ElyraCard(
                              radius: 22,
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 22,
                                        backgroundColor: plan.accentSoft,
                                        child: Text(
                                          initialsOf(log.staffName),
                                          style: ElyraText.h3(
                                            size: 13.5,
                                            color: plan.accentText,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              log.staffName,
                                              style: ElyraText.h3(size: 14.5),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              '${log.role} · ${log.outletName}',
                                              style: ElyraText.body(
                                                size: 12,
                                                color: ElyraColors.textMuted,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      ElyraPill(
                                        label: log.status,
                                        bg: ElyraColors.tealSoft,
                                        fg: ElyraColors.tealText,
                                        fontSize: 11,
                                      ),
                                    ],
                                  ),
                                  const Padding(
                                    padding: EdgeInsets.symmetric(vertical: 10),
                                    child: Divider(
                                      height: 1,
                                      color: Color(0xFFF2F2F5),
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Text(
                                        'In: ${log.clockIn} · GPS Verified',
                                        style: ElyraText.body(
                                          size: 12,
                                          color: ElyraColors.textBodyMuted,
                                        ),
                                      ),
                                      const Spacer(),
                                      Text(
                                        'View Photo ›',
                                        style: ElyraText.body(
                                          size: 12,
                                          weight: FontWeight.w700,
                                          color: ElyraColors.tealText,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 12),
                          ],
                        ],
                      ),
              ),
            ),
            if (plan.supportsAttendance)
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  child: ElyraPrimaryButton.plan(
                    plan: ElyraPlan.pro,
                    label: 'View Full Attendance History',
                    trailingIcon: Icons.arrow_forward_rounded,
                    height: 52,
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Attendance history log up to date.'),
                        ),
                      );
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
