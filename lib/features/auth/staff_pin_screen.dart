import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/state/elyra_models.dart';
import '../../core/state/elyra_scope.dart';
import '../../core/theme/elyra_plan.dart';
import '../../core/theme/elyra_tokens.dart';
import '../../shared/widgets/elyra_icons.dart';

/// Matches FigCraft Frame `Login Screen - Staff PIN Clicked` (1843).
class StaffPinScreen extends StatefulWidget {
  const StaffPinScreen({super.key});

  @override
  State<StaffPinScreen> createState() => _StaffPinScreenState();
}

class _StaffPinScreenState extends State<StaffPinScreen> {
  String _pin = '';

  void _tapDigit(String d) {
    if (_pin.length >= 6) return;
    setState(() => _pin += d);
    if (_pin.length == 6) {
      final navigator = Navigator.of(context);
      final store = context.elyra;
      Future.delayed(const Duration(milliseconds: 180), () {
        if (!mounted) return;
        final matched = store.staffList.where((s) => s.pin == _pin).toList();
        if (matched.isNotEmpty) {
          store.setCashier(matched.first.id);
        }
        navigator.popUntil((r) => r.isFirst);
        store.setMode(AppMode.staff);
      });
    }
  }

  void _backspace() {
    if (_pin.isEmpty) return;
    setState(() => _pin = _pin.substring(0, _pin.length - 1));
  }

  void _clear() {
    if (_pin.isEmpty) return;
    setState(() => _pin = '');
  }

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final outletShort = store.currentOutlet.name.split('·').first.trim();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: ElyraColors.darkDeep,
        body: Stack(
          children: [
            // Pin Glow Amber (51,-70 300x300)
            Positioned(
              top: -70,
              left: 0,
              right: 0,
              child: IgnorePointer(
                child: Center(
                  child: Container(
                    width: 300,
                    height: 300,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          plan.accentOnDark.withValues(alpha: 0.22),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            // Pin Glow Plum (210,580 240x240)
            Positioned(
              bottom: 54,
              right: -48,
              child: IgnorePointer(
                child: Container(
                  width: 240,
                  height: 240,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        ElyraColors.plum.withValues(alpha: 0.24),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SafeArea(
              child: Column(
                children: [
                  // Pin Top Bar (y=56, h=40)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                    child: SizedBox(
                      height: 40,
                      child: Row(
                        children: [
                          Material(
                            color: ElyraColors.darkTile,
                            shape: CircleBorder(
                              side: BorderSide(
                                color: Colors.white.withValues(alpha: 0.10),
                              ),
                            ),
                            child: InkWell(
                              customBorder: const CircleBorder(),
                              onTap: () => Navigator.of(context).maybePop(),
                              child: const SizedBox(
                                width: 40,
                                height: 40,
                                child: Center(
                                  child: ElyraBackArrow(color: Colors.white),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              'Staff PIN',
                              textAlign: TextAlign.center,
                              style: ElyraText.body(
                                size: 16,
                                weight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(width: 40),
                        ],
                      ),
                    ),
                  ),
                  const Spacer(flex: 3),
                  Text(
                    'Enter your 6-digit PIN',
                    style: ElyraText.h1(
                      size: 22,
                      color: Colors.white,
                      letterSpacing: 0,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Quick shift login for $outletShort',
                    style: ElyraText.body(
                      size: 13,
                      color: ElyraColors.textDim,
                    ),
                  ),
                  const SizedBox(height: 34),
                  // Pin Dots Row (16x16, 18px gap)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(6, (i) {
                      final filled = i < _pin.length;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 120),
                        margin: const EdgeInsets.symmetric(horizontal: 9),
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: filled
                              ? plan.accentOnDark
                              : ElyraColors.darkTile,
                          border: filled
                              ? null
                              : Border.all(
                                  color: Colors.white.withValues(alpha: 0.16),
                                  width: 1.5,
                                ),
                        ),
                      );
                    }),
                  ),
                  const Spacer(flex: 2),
                  // Numeric Keypad (260px wide, 68x68 keys, 18px row gap)
                  SizedBox(
                    width: 260,
                    child: Column(
                      children: [
                        for (final row in const [
                          ['1', '2', '3'],
                          ['4', '5', '6'],
                          ['7', '8', '9'],
                        ]) ...[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              for (final d in row)
                                _DarkCircleKey(
                                  label: d,
                                  onTap: () => _tapDigit(d),
                                ),
                            ],
                          ),
                          const SizedBox(height: 18),
                        ],
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: 68,
                              height: 68,
                              child: InkWell(
                                customBorder: const CircleBorder(),
                                onTap: _clear,
                                child: Center(
                                  child: Text(
                                    'Clear',
                                    style: ElyraText.body(
                                      size: 12,
                                      weight: FontWeight.w700,
                                      color: plan.accentOnDark,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            _DarkCircleKey(
                              label: '0',
                              onTap: () => _tapDigit('0'),
                            ),
                            SizedBox(
                              width: 68,
                              height: 68,
                              child: InkWell(
                                customBorder: const CircleBorder(),
                                onTap: _backspace,
                                child: const Center(
                                  child: Icon(
                                    Icons.backspace_outlined,
                                    color: Color(0xFFE5E7EB),
                                    size: 20,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Spacer(flex: 2),
                  TextButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    child: Text(
                      'Use email & password instead',
                      style: ElyraText.body(
                        size: 13.5,
                        weight: FontWeight.w600,
                        color: const Color(0xFFD1D5DB),
                      ).copyWith(
                        decoration: TextDecoration.underline,
                        decorationColor: const Color(0xFFD1D5DB),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DarkCircleKey extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _DarkCircleKey({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFF26282C),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 68,
          height: 68,
          child: Center(
            child: Text(
              label,
              style: ElyraText.body(
                size: 24,
                weight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
