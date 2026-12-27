import 'package:flutter/material.dart';
import '../../core/theme/elyra_plan.dart';
import '../../core/theme/elyra_tokens.dart';
import 'elyra_cards.dart';

class ElyraSubPageScaffold extends StatelessWidget {
  final ElyraPlan plan;
  final String title;
  final String? subtitle;
  final List<Widget>? actions;
  final Widget body;
  final Widget? bottomBar;

  const ElyraSubPageScaffold({
    super.key,
    required this.plan,
    required this.title,
    this.subtitle,
    this.actions,
    required this.body,
    this.bottomBar,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ElyraColors.bg,
      body: ElyraAmbientBackdrop(
        plan: plan,
        child: Column(
          children: [
            ElyraSubPageAppBar(
              title: title,
              subtitle: subtitle,
              actions: actions,
            ),
            Expanded(child: body),
            ?bottomBar,
          ],
        ),
      ),
    );
  }
}

/// Reproduces FigCraft's exact `Header Glow` (`Top Warm Wash` 402×130 angled
/// linear gradient + `Top Right Glow` x=240, y=-110, 240×200 elliptical radial).
class ElyraAmbientBackdrop extends StatelessWidget {
  final ElyraPlan plan;
  final Widget child;
  final double height;

  const ElyraAmbientBackdrop({
    super.key,
    required this.plan,
    required this.child,
    this.height = 200,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(child: ColoredBox(color: ElyraColors.bg)),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: 130,
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: const Alignment(0.30, -1.0),
                  end: const Alignment(0.0, 1.0),
                  colors: plan.topWarmWashColors,
                  stops: const [0.0, 0.55, 1.0],
                ),
              ),
            ),
          ),
        ),
        Positioned(
          top: -110,
          right: -78,
          width: 240,
          height: 200,
          child: IgnorePointer(
            child: CustomPaint(
              painter: _EllipticalRadialGlowPainter(plan.topRightGlowColors),
            ),
          ),
        ),
        child,
      ],
    );
  }
}

class _EllipticalRadialGlowPainter extends CustomPainter {
  final List<Color> colors;

  const _EllipticalRadialGlowPainter(this.colors);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(1.0, size.height / size.width);
    final r = size.width / 2;
    final rect = Rect.fromCircle(center: Offset(r, r), radius: r);
    final paint = Paint()
      ..shader = RadialGradient(
        colors: colors,
        stops: const [0.0, 0.45, 0.75, 1.0],
      ).createShader(rect);
    canvas.drawCircle(Offset(r, r), r, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _EllipticalRadialGlowPainter old) =>
      old.colors != colors;
}
