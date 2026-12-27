import 'package:flutter/material.dart';
import '../../core/state/elyra_models.dart';
import '../../core/state/elyra_scope.dart';
import '../../core/theme/elyra_plan.dart';
import '../../core/theme/elyra_tokens.dart';
import '../../shared/widgets/elyra_ambient_header.dart';
import '../../shared/widgets/elyra_brand_mark.dart';
import '../../shared/widgets/elyra_icons.dart';
import '../../shared/widgets/elyra_responsive.dart';
import 'staff_attendance_screen.dart';
import 'staff_orders_queue_screen.dart';
import 'staff_pos_screen.dart';
import 'staff_profile_screen.dart';
import 'staff_shift_summary_screen.dart';

class StaffShell extends StatefulWidget {
  const StaffShell({super.key});

  @override
  State<StaffShell> createState() => _StaffShellState();
}

class _StaffShellState extends State<StaffShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final isWide = ElyraBreakpoints.isWide(context);

    final pages = [
      const StaffPosScreen(),
      const StaffOrdersQueueScreen(),
      const StaffShiftSummaryScreen(),
      const StaffAttendanceScreen(),
      const StaffProfileScreen(),
    ];

    if (isWide) {
      return Scaffold(
        backgroundColor: ElyraColors.bg,
        body: Column(
          children: [
            _StaffWideTopBar(
              selectedIndex: _index,
              plan: plan,
              outletName: store.currentOutlet.name.split('·').first.trim(),
              onSelect: (i) => setState(() => _index = i),
              onLock: () => store.setMode(AppMode.auth),
            ),
            Expanded(
              child: IndexedStack(index: _index, children: pages),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      body: ElyraAmbientBackdrop(
        plan: plan,
        child: SafeArea(
          bottom: false,
          child: IndexedStack(index: _index, children: pages),
        ),
      ),
      bottomNavigationBar: ElyraBottomNavBar(
        selectedIndex: _index,
        labels: const ['POS', 'Orders', 'Shift', 'Absensi', 'Profile'],
        accent: plan.navActiveFill,
        onSelect: (i) => setState(() => _index = i),
        isStaff: true,
      ),
    );
  }
}

class _StaffWideTopBar extends StatelessWidget {
  final int selectedIndex;
  final ElyraPlan plan;
  final String outletName;
  final ValueChanged<int> onSelect;
  final VoidCallback onLock;

  const _StaffWideTopBar({
    required this.selectedIndex,
    required this.plan,
    required this.outletName,
    required this.onSelect,
    required this.onLock,
  });

  @override
  Widget build(BuildContext context) {
    final tabs = [
      (Icons.point_of_sale_rounded, 'POS'),
      (Icons.receipt_long_rounded, 'Orders'),
      (Icons.schedule_rounded, 'Shift'),
      (Icons.event_available_rounded, 'Absensi'),
      (Icons.person_outline_rounded, 'Profile'),
    ];
    return Container(
      height: 66,
      color: ElyraColors.dark,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          ElyraBrandMark(
            size: 36,
            radius: 10,
            background: plan.accent,
            letterColor: plan.onAccent,
          ),
          const SizedBox(width: 10),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Elyra Staff POS',
                style: ElyraText.brand(size: 16, color: Colors.white),
              ),
              Text(
                '$outletName · Shift #05',
                style: ElyraText.body(
                  size: 10.5,
                  color: const Color(0xFFCCCCCC),
                ),
              ),
            ],
          ),
          const SizedBox(width: 28),
          for (var i = 0; i < tabs.length; i++) ...[
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Material(
                color: selectedIndex == i
                    ? plan.accent
                    : ElyraColors.darkElevated,
                borderRadius: BorderRadius.circular(ElyraRadii.pill),
                child: InkWell(
                  borderRadius: BorderRadius.circular(ElyraRadii.pill),
                  onTap: () => onSelect(i),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          tabs[i].$1,
                          size: 16,
                          color: selectedIndex == i
                              ? plan.onAccent
                              : Colors.white,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          tabs[i].$2,
                          style: ElyraText.body(
                            size: 12.5,
                            weight: FontWeight.w700,
                            color: selectedIndex == i
                                ? plan.onAccent
                                : Colors.white,
                          ),
                        ),
                        if (i == 3 && !plan.supportsAttendance) ...[
                          const SizedBox(width: 5),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 1,
                            ),
                            decoration: BoxDecoration(
                              color: ElyraColors.plum,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              'PRO',
                              style: ElyraText.body(
                                size: 8.5,
                                weight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
          const Spacer(),
          Material(
            color: ElyraColors.darkElevated,
            shape: const StadiumBorder(
              side: BorderSide(color: ElyraColors.darkBorder),
            ),
            child: InkWell(
              customBorder: const StadiumBorder(),
              onTap: onLock,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.lock_outline_rounded,
                      size: 15,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Lock',
                      style: ElyraText.body(
                        size: 12.5,
                        weight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
