import 'package:flutter/material.dart';
import '../../../core/state/elyra_scope.dart';
import '../../../core/theme/elyra_plan.dart';
import '../../../core/theme/elyra_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/elyra_ambient_header.dart';
import '../../../shared/widgets/elyra_buttons.dart';
import '../../../shared/widgets/elyra_cards.dart';
import '../../../shared/widgets/elyra_responsive.dart';
import 'staff_form_screen.dart';

/// Matches FigCraft Frame `More - Staff Clicked` (2261 / 2799 / 3787).
class StaffListScreen extends StatelessWidget {
  const StaffListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final ratio = (store.staffList.length / plan.maxStaff).clamp(0.1, 1.0);

    return Scaffold(
      backgroundColor: ElyraColors.bg,
      body: ElyraAmbientBackdrop(
        plan: plan,
        child: Column(
          children: [
            const ElyraSubPageAppBar(title: 'Staff & Roles'),
            Expanded(
              child: ElyraContentMaxWidth(
                maxWidth: 820,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                  children: [
                    // Dark Team Seats Quota Card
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
                              'Team Seats · ${plan.displayName}',
                              style: ElyraText.body(
                                size: 12,
                                color: const Color(0xFFB0B3B8),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${store.staffList.length} / ${plan.maxStaff} Staff Accounts',
                              style: ElyraText.h1(
                                size: 22,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 14),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: LinearProgressIndicator(
                                value: ratio,
                                minHeight: 7,
                                backgroundColor: const Color(0xFF3C3E44),
                                valueColor:
                                    AlwaysStoppedAnimation(plan.accentOnDark),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Grouped white Staff List Card matching FigCraft 2261
                    ElyraCard(
                      radius: 24,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Column(
                        children: [
                          for (var i = 0; i < store.staffList.length; i++) ...[
                            Builder(builder: (_) {
                              final s = store.staffList[i];
                              final outletShort = store.outlets
                                      .where((o) => o.id == s.outletId)
                                      .map((o) => o.name.split('·').first.trim())
                                      .firstOrNull ??
                                  'Main Outlet';
                              final (avBg, avFg, pillBg, pillFg) =
                                  switch (s.role.toLowerCase()) {
                                'store manager' || 'owner' => (
                                    ElyraColors.amberSoft,
                                    ElyraColors.textPrimary,
                                    ElyraColors.amberSoft,
                                    ElyraColors.amberDeep,
                                  ),
                                'manager' || 'barista' => (
                                    ElyraColors.plumSoft,
                                    ElyraColors.plum,
                                    ElyraColors.plumSoft,
                                    ElyraColors.plum,
                                  ),
                                _ => (
                                    ElyraColors.tealSoft,
                                    ElyraColors.tealText,
                                    ElyraColors.tealSoft,
                                    ElyraColors.tealText,
                                  ),
                              };

                              return InkWell(
                                onTap: () => Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => StaffFormScreen(member: s),
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 14,
                                  ),
                                  child: Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 22,
                                        backgroundColor: avBg,
                                        child: Text(
                                          initialsOf(s.name),
                                          style: ElyraText.h3(
                                            size: 13.5,
                                            color: avFg,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 14),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              s.name,
                                              style: ElyraText.h3(size: 14.5),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              'PIN active · $outletShort',
                                              style: ElyraText.body(
                                                size: 12,
                                                color: ElyraColors.textMuted,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      ElyraPill(
                                        label: s.role,
                                        bg: pillBg,
                                        fg: pillFg,
                                        fontSize: 11,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 5,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                            if (i < store.staffList.length - 1)
                              Container(
                                height: 1,
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 16),
                                color: const Color(0xFFF2F2F5),
                              ),
                          ],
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
                  label: '+ Invite Staff Member',
                  height: 52,
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const StaffFormScreen()),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
