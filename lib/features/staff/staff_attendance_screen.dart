import 'package:flutter/material.dart';
import '../../core/state/elyra_models.dart';
import '../../core/state/elyra_scope.dart';
import '../../core/theme/elyra_plan.dart';
import '../../core/theme/elyra_tokens.dart';
import '../../core/utils/formatters.dart';
import '../../shared/widgets/elyra_ambient_header.dart';
import '../../shared/widgets/elyra_buttons.dart';
import '../../shared/widgets/elyra_cards.dart';
import '../../shared/widgets/elyra_empty_locked.dart';
import '../../shared/widgets/elyra_responsive.dart';
import '../upgrade/upgrade_plan_screen.dart';

/// Matches FigCraft `Staff - Absensi` (12848),
/// `Staff - Absensi - Take Photo Clicked` (12949),
/// `Staff - Absensi - Photo Review` (12992),
/// and `Staff - Absensi - Success` (13024).
class StaffAttendanceScreen extends StatelessWidget {
  const StaffAttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final isWide = ElyraBreakpoints.isWide(context);
    final outletStaff = store.currentOutletStaff.isEmpty
        ? store.staffList
        : store.currentOutletStaff;
    final clockedIn = outletStaff.where((s) => s.isClockedIn).length;
    final pending = outletStaff.length - clockedIn;

    if (!plan.supportsAttendance) {
      return Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ElyraLockedFeatureCard(
              requiredPlan: ElyraPlan.pro,
              featureTitle: 'Staff Attendance (Absensi)',
              description:
                  'Multi-staff selfie clock-in with GPS timestamp is exclusive to Elyra Pro.',
              onUpgrade: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const UpgradePlanScreen()),
              ),
            ),
          ),
        ),
      );
    }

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
                  Text('Absensi', style: ElyraText.h1(size: isWide ? 24 : 28)),
                  Text(
                    '${store.currentOutlet.name.split('·').first.trim()} · Sun, 27 Dec 2026',
                    style: ElyraText.body(
                      size: 12.5,
                      color: ElyraColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            ElyraPill(
              label: '$clockedIn / ${outletStaff.length} In',
              bg: ElyraColors.tealSoft,
              fg: ElyraColors.tealText,
              fontSize: 12,
            ),
          ],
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
                'SHIFT #05 · MULTI-STAFF ATTENDANCE',
                style: ElyraText.label(
                  color: const Color(0xFFCCCCCC),
                  size: 10.5,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '$clockedIn / ${outletStaff.length} Staff Clocked In',
                style: ElyraText.h1(size: 24, color: Colors.white),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  ElyraDotText(
                    text: '$clockedIn Clocked In',
                    dotColor: ElyraColors.teal,
                    textColor: ElyraColors.teal,
                    weight: FontWeight.w700,
                  ),
                  const SizedBox(width: 18),
                  ElyraDotText(
                    text: '$pending Not Yet',
                    dotColor: plan.accentOnDark,
                    textColor: plan.accentOnDark,
                    weight: FontWeight.w700,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        const ElyraSectionHeader(
          title: 'Main Outlet Staff',
          trailing: Text(
            '1 Device · Multi-Staff',
            style: TextStyle(fontSize: 11.5, color: ElyraColors.textMuted),
          ),
        ),
        const SizedBox(height: 10),
        for (final s in outletStaff) ...[
          _StaffAttendanceCard(
            member: s,
            plan: plan,
            onTakePhoto: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => _TakePhotoScreen(member: s)),
            ),
          ),
          const SizedBox(height: 12),
        ],
        ElyraCard(
          color: ElyraColors.surfaceMuted,
          borderColor: ElyraColors.borderSoft,
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              const Icon(
                Icons.info_outline_rounded,
                size: 18,
                color: ElyraColors.textMuted,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Tap Take Photo to clock in or out each staff member on this device. Photos are saved with timestamp for owner review.',
                  style: ElyraText.body(
                    size: 11.5,
                    color: ElyraColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StaffAttendanceCard extends StatelessWidget {
  final StaffMember member;
  final ElyraPlan plan;
  final VoidCallback onTakePhoto;

  const _StaffAttendanceCard({
    required this.member,
    required this.plan,
    required this.onTakePhoto,
  });

  @override
  Widget build(BuildContext context) {
    final inDone = member.isClockedIn;
    return ElyraCard(
      padding: const EdgeInsets.all(16),
      borderColor: inDone ? ElyraColors.border : plan.accent,
      borderWidth: inDone ? 1 : 1.6,
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 23,
                backgroundColor:
                    inDone ? ElyraColors.tealSoft : plan.accentSoft,
                child: Text(
                  initialsOf(member.name),
                  style: ElyraText.h3(
                    size: 13.5,
                    color: inDone ? ElyraColors.tealText : plan.accentText,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(member.name, style: ElyraText.h3(size: 15)),
                    Text(
                      '${member.role} · Main Outlet',
                      style: ElyraText.body(
                        size: 12,
                        color: ElyraColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              ElyraPill(
                label: inDone ? 'Clocked In' : 'Not Yet',
                bg: inDone ? ElyraColors.tealSoft : plan.accentSoft,
                fg: inDone ? ElyraColors.tealText : plan.accentText,
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(),
          ),
          Row(
            children: [
              Expanded(
                child: Text(
                  inDone
                      ? 'In: ${member.clockInTime} · Photo saved'
                      : 'No record yet today',
                  style: ElyraText.body(
                    size: 12,
                    weight: FontWeight.w600,
                    color: inDone ? ElyraColors.tealText : plan.accentText,
                  ),
                ),
              ),
              inDone
                  ? ElyraOutlineButton(
                      label: 'Take Photo',
                      icon: Icons.camera_alt_outlined,
                      height: 38,
                      fullWidth: false,
                      onPressed: onTakePhoto,
                    )
                  : ElyraPrimaryButton.plan(
                      plan: plan,
                      label: 'Take Photo',
                      icon: Icons.camera_alt_outlined,
                      height: 38,
                      fullWidth: false,
                      onPressed: onTakePhoto,
                    ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TakePhotoScreen extends StatefulWidget {
  final StaffMember member;

  const _TakePhotoScreen({required this.member});

  @override
  State<_TakePhotoScreen> createState() => _TakePhotoScreenState();
}

class _TakePhotoScreenState extends State<_TakePhotoScreen> {
  bool _captured = false;
  bool _success = false;
  bool _flashOn = false;

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final outletStaff = store.currentOutletStaff.isEmpty
        ? store.staffList
        : store.currentOutletStaff;
    final clockedInCount = outletStaff.where((s) => s.isClockedIn).length;

    if (_success) {
      // Exact FigCraft `Staff - Absensi - Success` (13024)
      return Scaffold(
        body: ElyraAmbientBackdrop(
          plan: plan,
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 28, 20, 24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: Column(
                    children: [
                      Container(
                        width: 82,
                        height: 82,
                        decoration: BoxDecoration(
                          color: ElyraColors.tealSoft,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: ElyraColors.teal,
                            width: 2,
                          ),
                        ),
                        child: const Icon(
                          Icons.check_rounded,
                          color: ElyraColors.tealText,
                          size: 38,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text('Clock In Recorded!', style: ElyraText.h1(size: 26)),
                      const SizedBox(height: 4),
                      Text(
                        '${widget.member.name} · ${widget.member.shiftLabel}',
                        style: ElyraText.body(color: ElyraColors.textMuted),
                      ),
                      const SizedBox(height: 22),
                      ElyraCard(
                        padding: const EdgeInsets.all(20),
                        radius: ElyraRadii.xl,
                        child: Column(
                          children: [
                            Text(
                              'CLOCK IN TIME',
                              style: ElyraText.label(size: 10.5),
                            ),
                            const SizedBox(height: 4),
                            Text('08:05 AM', style: ElyraText.h1(size: 32)),
                            Text(
                              'Sun, 27 Dec 2026',
                              style: ElyraText.body(
                                size: 12,
                                color: ElyraColors.textMuted,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: ElyraColors.surfaceMuted,
                                borderRadius:
                                    BorderRadius.circular(ElyraRadii.md),
                              ),
                              child: Row(
                                children: [
                                  ClipOval(
                                    child: Image.asset(
                                      'assets/images/staff_selfie.jpg',
                                      width: 40,
                                      height: 40,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          widget.member.name,
                                          style: ElyraText.h3(size: 13.5),
                                        ),
                                        Text(
                                          widget.member.role,
                                          style: ElyraText.body(
                                            size: 11,
                                            color: ElyraColors.textMuted,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const ElyraPill(
                                    label: 'Clocked In',
                                    bg: ElyraColors.tealSoft,
                                    fg: ElyraColors.tealText,
                                    fontSize: 10.5,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),
                            _AbsRow('Outlet', 'Main Outlet'),
                            const SizedBox(height: 8),
                            _AbsRow(
                              'Location',
                              'GPS Verified',
                              valueColor: ElyraColors.tealText,
                            ),
                            const SizedBox(height: 8),
                            _AbsRow('Photo Proof', 'Saved · #ABS-20261227-03'),
                            const SizedBox(height: 8),
                            _AbsRow(
                              'Shift Attendance',
                              '$clockedInCount / ${outletStaff.length} Staff Clocked In',
                              valueColor: ElyraColors.tealText,
                            ),
                            const SizedBox(height: 8),
                            _AbsRow('Recorded By', 'Device · Counter 01'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      ElyraOutlineButton(
                        label: 'Clock In Another Staff',
                        height: 50,
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                      const SizedBox(height: 10),
                      ElyraPrimaryButton.plan(
                        plan: plan,
                        label: 'Back to Absensi',
                        height: 52,
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    // Camera (12949) & Review Photo (12992)
    return Scaffold(
      backgroundColor: ElyraColors.darkDeep,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 8),
              child: Row(
                children: [
                  Material(
                    color: const Color(0xFF25272E),
                    shape: const CircleBorder(
                      side: BorderSide(color: ElyraColors.darkBorder),
                    ),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => Navigator.of(context).pop(),
                      child: const SizedBox(
                        width: 40,
                        height: 40,
                        child: Icon(
                          Icons.arrow_back_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _captured ? 'Review Photo' : 'Absensi Photo',
                      style: ElyraText.h2(size: 18, color: Colors.white),
                    ),
                  ),
                  ElyraPill(
                    label: '08:05 AM',
                    bg: const Color(0xFF25272E),
                    fg: Colors.white,
                    borderColor: ElyraColors.darkBorder,
                    fontSize: 11,
                  ),
                ],
              ),
            ),
            // Dark staff info bar
            Container(
              margin: const EdgeInsets.fromLTRB(18, 4, 18, 14),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF22242A),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: ElyraColors.darkBorder),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: plan.accentSoft,
                    child: Text(
                      initialsOf(widget.member.name),
                      style: ElyraText.h3(size: 13, color: plan.accentText),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.member.name,
                          style: ElyraText.h3(size: 14, color: Colors.white),
                        ),
                        Text(
                          '${widget.member.role} · Main Outlet',
                          style: ElyraText.body(
                            size: 11.5,
                            color: const Color(0xFFBBBBBB),
                          ),
                        ),
                      ],
                    ),
                  ),
                  ElyraPill(
                    label: 'Clock In',
                    bg: plan.accent,
                    fg: plan.onAccent,
                    fontSize: 11,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                  ),
                ],
              ),
            ),
            // Center preview
            Expanded(
              child: _captured
                  ? Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.asset(
                              'assets/images/staff_selfie.jpg',
                              fit: BoxFit.cover,
                            ),
                            Positioned(
                              top: 12,
                              right: 12,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xCC141518),
                                  borderRadius:
                                      BorderRadius.circular(ElyraRadii.pill),
                                  border: Border.all(color: ElyraColors.teal),
                                ),
                                child: Text(
                                  '✓ Clear',
                                  style: ElyraText.body(
                                    size: 11.5,
                                    weight: FontWeight.w700,
                                    color: ElyraColors.teal,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              left: 14,
                              bottom: 14,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const ElyraDotText(
                                    text: 'Main Outlet · GPS Verified',
                                    dotColor: ElyraColors.teal,
                                    textColor: ElyraColors.teal,
                                    weight: FontWeight.w700,
                                  ),
                                  Text(
                                    'Sun, 27 Dec 2026 · 08:05 AM',
                                    style: ElyraText.body(
                                      size: 11,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF142A29),
                            borderRadius:
                                BorderRadius.circular(ElyraRadii.pill),
                            border: Border.all(color: ElyraColors.teal),
                          ),
                          child: const ElyraDotText(
                            text: 'Main Outlet · GPS Verified · 27 Dec 2026',
                            dotColor: ElyraColors.teal,
                            textColor: ElyraColors.teal,
                            fontSize: 11.5,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Front camera active · Ensure good lighting',
                          style: ElyraText.body(
                            size: 11.5,
                            color: const Color(0xFFBBBBBB),
                          ),
                        ),
                        const SizedBox(height: 18),
                      ],
                    ),
            ),
            // Bottom dark drawer matching FigCraft 12949 / 12992
            Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(
                20,
                12,
                20,
                24 + MediaQuery.paddingOf(context).bottom,
              ),
              decoration: const BoxDecoration(
                color: Color(0xFF1D1F24),
                borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                border: Border(top: BorderSide(color: Color(0xFF2D3038))),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 18),
                    decoration: BoxDecoration(
                      color: const Color(0xFF4B5563),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  if (_captured) ...[
                    Text(
                      'Looks good?',
                      style: ElyraText.h2(size: 20, color: Colors.white),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Confirm this photo to record ${widget.member.name}'s clock in.",
                      textAlign: TextAlign.center,
                      style: ElyraText.body(
                        size: 12,
                        color: const Color(0xFFBBBBBB),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 50,
                            child: OutlinedButton(
                              onPressed: () =>
                                  setState(() => _captured = false),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.white,
                                side: const BorderSide(
                                  color: ElyraColors.darkBorder,
                                ),
                                shape: const StadiumBorder(),
                              ),
                              child: Text(
                                'Retake',
                                style: ElyraText.h3(
                                  size: 14,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElyraPrimaryButton.plan(
                            plan: plan,
                            label: 'Clock In',
                            height: 50,
                            onPressed: () {
                              store.clockInStaff(widget.member.id);
                              setState(() => _success = true);
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Retake returns to camera · Clock In saves timestamp & photo',
                      style: ElyraText.body(
                        size: 11,
                        color: const Color(0xFF9CA3AF),
                      ),
                    ),
                  ] else ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _CamControl(
                          icon: Icons.flip_camera_ios_outlined,
                          label: 'Flip',
                          onTap: () {},
                        ),
                        Column(
                          children: [
                            GestureDetector(
                              onTap: () => setState(() => _captured = true),
                              child: Container(
                                width: 76,
                                height: 76,
                                padding: const EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: plan.accentOnDark,
                                    width: 4,
                                  ),
                                ),
                                child: const DecoratedBox(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Tap to capture',
                              style: ElyraText.h3(
                                size: 12,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        _CamControl(
                          icon: _flashOn
                              ? Icons.flash_on_rounded
                              : Icons.flash_off_rounded,
                          label: 'Flash',
                          onTap: () => setState(() => _flashOn = !_flashOn),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CamControl extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _CamControl({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Material(
          color: const Color(0xFF32353D),
          shape: const CircleBorder(
            side: BorderSide(color: ElyraColors.darkBorder),
          ),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: SizedBox(
              width: 52,
              height: 52,
              child: Icon(icon, color: Colors.white, size: 22),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: ElyraText.body(size: 11.5, color: const Color(0xFFCCCCCC)),
        ),
      ],
    );
  }
}

class _AbsRow extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;

  const _AbsRow(
    this.label,
    this.value, {
    this.valueColor = ElyraColors.textPrimary,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: ElyraText.body(size: 12.5, color: ElyraColors.textMuted),
        ),
        const Spacer(),
        Text(value, style: ElyraText.h3(size: 12.5, color: valueColor)),
      ],
    );
  }
}
