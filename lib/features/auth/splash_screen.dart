import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/state/elyra_models.dart';
import '../../core/state/elyra_scope.dart';
import '../../core/theme/elyra_plan.dart';
import '../../core/theme/elyra_tokens.dart';
import '../../shared/widgets/elyra_brand_mark.dart';

/// Matches FigCraft Frame `Splash Screen` (75).
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  Timer? _navTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..forward();
    _navTimer = Timer(const Duration(milliseconds: 1700), () {
      if (mounted) context.elyra.setMode(AppMode.auth);
    });
  }

  @override
  void dispose() {
    _navTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final plan = context.elyra.plan;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
      backgroundColor: ElyraColors.darkDeep,
      body: GestureDetector(
        onTap: () => context.elyra.setMode(AppMode.auth),
        child: Stack(
          children: [
            // Soft ambient glow orbs matching FigCraft 75
            Positioned(
              top: -60,
              right: -83,
              child: _GlowOrb(
                size: 300,
                color: ElyraColors.plum.withValues(alpha: 0.34),
              ),
            ),
            Positioned(
              bottom: -6,
              left: -90,
              child: _GlowOrb(
                size: 260,
                color: ElyraColors.teal.withValues(alpha: 0.24),
              ),
            ),
            Center(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, _) {
                  final t = Curves.easeOutCubic.transform(_controller.value);
                  return Opacity(
                    opacity: t.clamp(0.0, 1.0),
                    child: Transform.scale(
                      scale: 0.94 + 0.06 * t,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: 300,
                            height: 332,
                            child: Stack(
                              alignment: Alignment.center,
                              clipBehavior: Clip.none,
                              children: [
                                Positioned(
                                  top: -40,
                                  child: _GlowOrb(
                                    size: 380,
                                    color: plan.accentOnDark
                                        .withValues(alpha: 0.22),
                                  ),
                                ),
                                // Outer halo ring (300×300, #FFFFFF@0.05)
                                Positioned(
                                  top: 0,
                                  child: Container(
                                    width: 300,
                                    height: 300,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: Colors.white
                                            .withValues(alpha: 0.05),
                                      ),
                                    ),
                                  ),
                                ),
                                // Inner halo ring (208×208, #FFFFFF@0.08)
                                Positioned(
                                  top: 46,
                                  child: Container(
                                    width: 208,
                                    height: 208,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: Colors.white
                                            .withValues(alpha: 0.08),
                                      ),
                                    ),
                                  ),
                                ),
                                // Orbit dots matching exact FigCraft 75 coords
                                const Positioned(
                                  top: 57,
                                  right: 19,
                                  child: _Dot(ElyraColors.amber, 10),
                                ),
                                const Positioned(
                                  top: 73,
                                  left: 21,
                                  child: _Dot(Color(0xFF9F5878), 8),
                                ),
                                const Positioned(
                                  top: 255,
                                  right: 49,
                                  child: _Dot(ElyraColors.teal, 8),
                                ),
                                // Emblem badge (88×88, cr=28)
                                Positioned(
                                  top: 106,
                                  child: ElyraBrandMark(
                                    size: 88,
                                    radius: 28,
                                    background: const Color(0xFF24262B),
                                    letterColor: plan.accentOnDark,
                                    border: Border.all(
                                      color: plan.accentOnDark
                                          .withValues(alpha: 0.28),
                                      width: 1.5,
                                    ),
                                  ),
                                ),
                                // Wordmark tucked inside bottom of outer ring
                                Positioned(
                                  top: 211,
                                  child: Text(
                                    'Elyra',
                                    textAlign: TextAlign.center,
                                    style: ElyraText.brand(
                                      size: 54,
                                      color: Colors.white,
                                      height: 1.15,
                                    ),
                                  ),
                                ),
                                // POINT OF SALES pill (128×24, cr=12)
                                Positioned(
                                  top: 283,
                                  child: Container(
                                    height: 24,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                    ),
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: plan.accentOnDark
                                          .withValues(alpha: 0.12),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: plan.accentOnDark
                                            .withValues(alpha: 0.23),
                                      ),
                                    ),
                                    child: Text(
                                      'POINT OF SALES',
                                      style: ElyraText.label(
                                        color: plan.accentOnDark,
                                        size: 10.5,
                                        letterSpacing: 1.1,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            'Now, Tomorrow, Together.',
                            style: ElyraText.body(
                              size: 13.5,
                              color: const Color(0xFFB0B3B8),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 50,
              child: Column(
                children: [
                  AnimatedBuilder(
                    animation: _controller,
                    builder: (_, _) => SizedBox(
                      width: 112,
                      height: 4,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(2),
                        child: LinearProgressIndicator(
                          value: Curves.easeOutCubic
                              .transform(_controller.value)
                              .clamp(0.05, 1.0),
                          backgroundColor: Colors.white.withValues(alpha: 0.14),
                          valueColor: AlwaysStoppedAnimation(plan.accentOnDark),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 42),
                  Text(
                    'Elyra POS · Built for modern stores\nv0.1.0',
                    textAlign: TextAlign.center,
                    style: ElyraText.body(
                      size: 11.5,
                      color: const Color(0xFF9CA3AF),
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }
}

class _GlowOrb extends StatelessWidget {
  final double size;
  final Color color;

  const _GlowOrb({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [color, Colors.transparent],
          ),
        ),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  final Color color;
  final double size;

  const _Dot(this.color, this.size);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
