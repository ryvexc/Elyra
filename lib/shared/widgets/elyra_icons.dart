import 'package:flutter/material.dart';
import '../../core/theme/elyra_plan.dart';
import '../../core/theme/elyra_tokens.dart';
import 'elyra_figcraft_vectors.dart';

/// Custom geometric & vector icons reproduced pixel-for-pixel from FigCraft
/// `document.json` nodes and `vectors[0..34]`.
class ElyraKeypadDotIcon extends StatelessWidget {
  final double size;

  const ElyraKeypadDotIcon({super.key, this.size = 18});

  @override
  Widget build(BuildContext context) {
    final colors = [
      ElyraColors.plumDark,
      ElyraColors.plum,
      ElyraColors.plumDark,
      ElyraColors.plum,
      const Color(0xFF9B5A78),
      ElyraColors.plum,
      const Color(0xFFB57C96),
      const Color(0xFF9B5A78),
      const Color(0xFFB57C96),
    ];
    return SizedBox(
      width: size,
      height: size,
      child: GridView.count(
        padding: EdgeInsets.zero,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 3,
        mainAxisSpacing: size * 0.14,
        crossAxisSpacing: size * 0.14,
        children: [
          for (final c in colors)
            DecoratedBox(
              decoration: BoxDecoration(color: c, shape: BoxShape.circle),
            ),
        ],
      ),
    );
  }
}

class ElyraGoogleMark extends StatelessWidget {
  const ElyraGoogleMark({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 18,
      height: 18,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: ElyraColors.tealSoft,
        shape: BoxShape.circle,
      ),
      child: Text(
        'G',
        style: ElyraText.body(
          size: 11.5,
          weight: FontWeight.w800,
          color: ElyraColors.tealText,
          height: 1.0,
        ),
      ),
    );
  }
}

/// FigCraft `Globe Icon` (`741`, `14×14`): ring + meridian + equator.
class ElyraGlobeIcon extends StatelessWidget {
  final Color color;
  final double size;

  const ElyraGlobeIcon({
    super.key,
    this.color = const Color(0xFFD1D5DB),
    this.size = 14,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _GlobePainter(color)),
    );
  }
}

class _GlobePainter extends CustomPainter {
  final Color color;
  const _GlobePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final ring = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    final mer = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;
    canvas.drawOval(Rect.fromLTWH(0.7, 0.7, size.width - 1.4, size.height - 1.4), ring);
    canvas.drawOval(
      Rect.fromLTWH(size.width * 0.27, 0.7, size.width * 0.46, size.height - 1.4),
      mer,
    );
    canvas.drawRect(
      Rect.fromLTWH(0.8, size.height * 0.46, size.width - 1.6, 1.2),
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(covariant _GlobePainter old) => old.color != color;
}

/// FigCraft `Icon Mail` (`766`, `20×20`): `16×12 cr=2.5` body + `vecRef=13` flap.
class ElyraMailIcon extends StatelessWidget {
  final Color color;

  const ElyraMailIcon({super.key, this.color = ElyraColors.textMuted});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 20,
      height: 20,
      child: Stack(
        children: [
          Positioned(
            left: 2,
            top: 4,
            child: Container(
              width: 16,
              height: 12,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2.5),
                border: Border.all(color: color, width: 1.6),
              ),
            ),
          ),
          Positioned(
            left: 3.5,
            top: 5.5,
            child: ElyraVector(
              ref: 13,
              width: 13,
              height: 5,
              strokeColor: color,
              strokeWidth: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

/// FigCraft `Icon Lock Login` (`772`, `20×20`): shackle arch + rounded case + dot.
class ElyraLockIcon extends StatelessWidget {
  final Color color;
  final double size;

  const ElyraLockIcon({
    super.key,
    this.color = ElyraColors.textMuted,
    this.size = 20,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _LockPainter(color)),
    );
  }
}

class _LockPainter extends CustomPainter {
  final Color color;
  const _LockPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 20.0;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6 * s
      ..strokeCap = StrokeCap.round;
    final arch = Path()
      ..moveTo(5.8 * s, 8.2 * s)
      ..lineTo(5.8 * s, 6.2 * s)
      ..arcToPoint(
        Offset(14.2 * s, 6.2 * s),
        radius: Radius.circular(4.2 * s),
      )
      ..lineTo(14.2 * s, 8.2 * s);
    canvas.drawPath(arch, stroke);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(3.2 * s, 8.2 * s, 13.5 * s, 10.0 * s),
        Radius.circular(2.5 * s),
      ),
      stroke,
    );
    canvas.drawCircle(
      Offset(10.0 * s, 13.2 * s),
      1.3 * s,
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(covariant _LockPainter old) => old.color != color;
}

/// FigCraft `Hide Sales Toggle` / `Icon Eye Clean` (`286` / `777`, `20×20`).
class ElyraEyeIcon extends StatelessWidget {
  final Color color;
  final bool slashed;

  const ElyraEyeIcon({
    super.key,
    this.color = ElyraColors.textMuted,
    this.slashed = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 20,
      height: 20,
      child: Stack(
        children: [
          Positioned(
            left: 1.5,
            top: 5.2,
            child: ElyraVector(
              ref: 1,
              width: 17,
              height: 9.5,
              strokeColor: color,
              strokeWidth: 1.5,
            ),
          ),
          Positioned(
            left: 8.4,
            top: 8.4,
            child: Container(
              width: 3.2,
              height: 3.2,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
          ),
          if (slashed)
            Positioned(
              left: 3.5,
              top: 4.0,
              child: ElyraVector(
                ref: 2,
                width: 13,
                height: 12,
                strokeColor: color,
                strokeWidth: 1.6,
              ),
            ),
        ],
      ),
    );
  }
}

/// FigCraft `Header Profile Button` (`266`): 28×28 outline (stroke 2.2) with
/// filled head (10.5,5.5 7×7) and clipped body ellipse (6,15.5 16×11).
class ElyraProfileCircleIcon extends StatelessWidget {
  final double size;
  final Color color;

  const ElyraProfileCircleIcon({
    super.key,
    this.size = 28,
    this.color = ElyraColors.textPrimary,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _ProfilePainter(color)),
    );
  }
}

class _ProfilePainter extends CustomPainter {
  final Color color;
  const _ProfilePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final k = size.width / 28.0;
    final circle = Rect.fromLTWH(0, 0, size.width, size.height);
    canvas.save();
    canvas.clipPath(Path()..addOval(circle));
    final fill = Paint()..color = color;
    canvas.drawOval(Rect.fromLTWH(10.5 * k, 5.5 * k, 7 * k, 7 * k), fill);
    canvas.drawOval(Rect.fromLTWH(6 * k, 15.5 * k, 16 * k, 11 * k), fill);
    canvas.restore();
    // Inside-aligned 2.2px stroke.
    canvas.drawOval(
      circle.deflate(1.1 * k),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2 * k,
    );
  }

  @override
  bool shouldRepaint(covariant _ProfilePainter old) => old.color != color;
}

/// FigCraft `Header Notification Bell` (`270`, `28×26`) using `vecRef=0`.
class ElyraBellIcon extends StatelessWidget {
  final int unreadCount;
  final Color color;

  const ElyraBellIcon({
    super.key,
    this.unreadCount = 0,
    this.color = ElyraColors.textPrimary,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 28,
      height: 26,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 3,
            top: 5,
            child: ElyraVector(
              ref: 0,
              width: 18,
              height: 18,
              strokeColor: color,
              strokeWidth: 2.1,
            ),
          ),
          Positioned(
            left: 9.5,
            top: 21,
            child: Container(
              width: 5,
              height: 3.6,
              decoration: BoxDecoration(
                color: color,
                borderRadius: const BorderRadius.all(
                  Radius.elliptical(2.5, 1.8),
                ),
              ),
            ),
          ),
          if (unreadCount > 0)
            Positioned(
              left: 14,
              top: -2,
              child: Container(
                width: 16,
                height: 16,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: ElyraColors.danger,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '$unreadCount',
                  style: ElyraText.body(
                    size: 10,
                    weight: FontWeight.w700,
                    color: Colors.white,
                    height: 1,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// FigCraft `POS Icon Tile` (`278`, `36×36 cr=12` inside `Hero Sales Card`).
class ElyraHeroPosTile extends StatelessWidget {
  final Color accent;

  const ElyraHeroPosTile({super.key, required this.accent});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: const Color(0xFF323438),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 12,
            top: 8,
            child: Container(
              width: 12,
              height: 8,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(1.5),
                border: Border.all(color: Colors.white, width: 1.6),
              ),
            ),
          ),
          Positioned(
            left: 9,
            top: 14,
            child: Container(
              width: 18,
              height: 12,
              decoration: BoxDecoration(
                color: accent,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          Positioned(
            left: 14,
            top: 19,
            child: Container(
              width: 8,
              height: 2,
              decoration: BoxDecoration(
                color: ElyraColors.dark,
                borderRadius: BorderRadius.circular(1),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// FigCraft `Icon Search` (`397`, `20×20`): `13×13` ring + `vecRef=7` handle.
class ElyraSearchIcon extends StatelessWidget {
  final Color color;

  const ElyraSearchIcon({super.key, this.color = ElyraColors.textMuted});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 20,
      height: 20,
      child: Stack(
        children: [
          Positioned(
            left: 2,
            top: 2,
            child: Container(
              width: 13,
              height: 13,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: color, width: 1.7),
              ),
            ),
          ),
          Positioned(
            left: 13.2,
            top: 13.2,
            child: ElyraVector(
              ref: 7,
              width: 4.5,
              height: 5.0,
              strokeColor: color,
              strokeWidth: 1.8,
            ),
          ),
        ],
      ),
    );
  }
}

/// FigCraft `Icon Filter` (`401`, `20×20`): 3 centered horizontal bars.
class ElyraFilterBarsIcon extends StatelessWidget {
  final Color color;

  const ElyraFilterBarsIcon({super.key, this.color = ElyraColors.textPrimary});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 20,
      height: 20,
      child: Stack(
        children: [
          Positioned(
            left: 3,
            top: 5,
            child: Container(
              width: 14,
              height: 1.8,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(1),
              ),
            ),
          ),
          Positioned(
            left: 5,
            top: 9.5,
            child: Container(
              width: 10,
              height: 1.8,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(1),
              ),
            ),
          ),
          Positioned(
            left: 7,
            top: 14,
            child: Container(
              width: 6,
              height: 1.8,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(1),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// FigCraft `Back Arrow` (`vecRef=15`, `13×12`).
class ElyraBackArrow extends StatelessWidget {
  final Color color;
  final double size;

  const ElyraBackArrow({
    super.key,
    this.color = ElyraColors.textPrimary,
    this.size = 13,
  });

  @override
  Widget build(BuildContext context) {
    return ElyraVector(
      ref: 15,
      width: size,
      height: size * (12 / 13),
      strokeColor: color,
      strokeWidth: 2.0,
    );
  }
}

/// FigCraft `Forward Arrow` (`vecRef=14`, `12×11`).
class ElyraForwardArrow extends StatelessWidget {
  final Color color;
  final double width;

  const ElyraForwardArrow({
    super.key,
    this.color = Colors.white,
    this.width = 12,
  });

  @override
  Widget build(BuildContext context) {
    return ElyraVector(
      ref: 14,
      width: width,
      height: width * (11 / 12),
      strokeColor: color,
      strokeWidth: 2.0,
    );
  }
}

/// FigCraft `Plus Icon` (`vecRef=6`, `14×14` or `12×12`).
class ElyraPlusIcon extends StatelessWidget {
  final Color color;
  final double size;
  final double strokeWidth;

  const ElyraPlusIcon({
    super.key,
    this.color = ElyraColors.textPrimary,
    this.size = 14,
    this.strokeWidth = 2.2,
  });

  @override
  Widget build(BuildContext context) {
    return ElyraVector(
      ref: 6,
      width: size,
      height: size,
      strokeColor: color,
      strokeWidth: strokeWidth,
    );
  }
}

/// FigCraft `Pencil Icon` (`vecRef=8`, `13×13`).
class ElyraPencilIcon extends StatelessWidget {
  final Color color;
  final double size;

  const ElyraPencilIcon({
    super.key,
    this.color = ElyraColors.textPrimary,
    this.size = 13,
  });

  @override
  Widget build(BuildContext context) {
    return ElyraVector(
      ref: 8,
      width: size,
      height: size,
      strokeColor: color,
      strokeWidth: 1.7,
    );
  }
}

/// FigCraft `Trash Icon` (`vecRef=23`, `18×18`).
class ElyraTrashIcon extends StatelessWidget {
  final Color color;
  final double size;

  const ElyraTrashIcon({
    super.key,
    this.color = const Color(0xFFB91C1C),
    this.size = 18,
  });

  @override
  Widget build(BuildContext context) {
    return ElyraVector(
      ref: 23,
      width: size,
      height: size,
      strokeColor: color,
      strokeWidth: size >= 17 ? 2.0 : 1.8,
    );
  }
}

/// FigCraft `Export Arrow` (`vecRef=11`, `12×14`).
class ElyraExportIcon extends StatelessWidget {
  final Color color;

  const ElyraExportIcon({super.key, this.color = ElyraColors.textPrimary});

  @override
  Widget build(BuildContext context) {
    return ElyraVector(
      ref: 11,
      width: 12,
      height: 14,
      strokeColor: color,
      strokeWidth: 2.0,
    );
  }
}

/// FigCraft `Chevron Right` (`vecRef=19` `5×10` or `vecRef=17` `5.5×11`).
class ElyraChevronRight extends StatelessWidget {
  final Color color;
  final double height;

  const ElyraChevronRight({
    super.key,
    this.color = const Color(0xFF8E8E93),
    this.height = 10,
  });

  @override
  Widget build(BuildContext context) {
    return ElyraVector(
      ref: 19,
      width: height * 0.5,
      height: height,
      strokeColor: color,
      strokeWidth: 1.8,
    );
  }
}

/// FigCraft `Chevron Down` (`vecRef=3`, `9×5`).
class ElyraChevronDown extends StatelessWidget {
  final Color color;
  final double width;

  const ElyraChevronDown({
    super.key,
    this.color = Colors.white,
    this.width = 9,
  });

  @override
  Widget build(BuildContext context) {
    return ElyraVector(
      ref: 3,
      width: width,
      height: width * (5 / 9),
      strokeColor: color,
      strokeWidth: 1.7,
    );
  }
}

/// FigCraft `Check Tick` (`vecRef=16`, `7.8×6`).
class ElyraCheckTick extends StatelessWidget {
  final Color color;
  final double width;

  const ElyraCheckTick({
    super.key,
    this.color = Colors.white,
    this.width = 9,
  });

  @override
  Widget build(BuildContext context) {
    return ElyraVector(
      ref: 16,
      width: width,
      height: width * (6 / 7.8),
      strokeColor: color,
      strokeWidth: 2.0,
    );
  }
}

enum ElyraMoreGlyphKind {
  quotaReceipt,
  quotaStaff,
  outlets,
  staff,
  attendance,
  printers,
  payments,
  taxes,
  help,
  settings,
}

/// Exact custom `More` screen icons from FigCraft `1086` / `1713` / `3466`
/// (`1112`, `1119`, `13061..13125`), plan-themed per FigCraft node colors.
class ElyraMoreMenuGlyph extends StatelessWidget {
  final ElyraMoreGlyphKind kind;
  final ElyraPlan? plan;

  const ElyraMoreMenuGlyph({
    super.key,
    required this.kind,
    this.plan,
  });

  @override
  Widget build(BuildContext context) {
    final isPro = plan == ElyraPlan.pro;
    final isLite = plan == ElyraPlan.lite;
    final accentSoft = isLite
        ? ElyraColors.tealSoft
        : isPro
            ? ElyraColors.plumSoft
            : ElyraColors.amberSoft;
    final accentFill = isLite
        ? ElyraColors.teal
        : isPro
            ? ElyraColors.plum
            : ElyraColors.amber;
    final accentStroke = isLite
        ? ElyraColors.tealText
        : isPro
            ? const Color(0xFF52293C)
            : const Color(0xFF9A3412);
    final peopleBg = isLite ? ElyraColors.tealSoft : ElyraColors.plumSoft;
    final peopleMain = isLite ? ElyraColors.tealText : ElyraColors.plum;
    final peopleSub = isLite ? const Color(0xFF4FD1C5) : const Color(0xFFB07D95);
    final taxStroke = isLite
        ? ElyraColors.tealText
        : isPro
            ? ElyraColors.plum
            : const Color(0xFF9A3412);

    switch (kind) {
      case ElyraMoreGlyphKind.quotaReceipt:
        return Container(
          width: 30,
          height: 30,
          decoration: const BoxDecoration(
            color: ElyraColors.tealSoft,
            shape: BoxShape.circle,
          ),
          child: Stack(
            children: [
              Positioned(
                left: 9,
                top: 8,
                child: Container(
                  width: 12,
                  height: 14,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(2.5),
                    border: Border.all(color: ElyraColors.tealText, width: 1.6),
                  ),
                ),
              ),
              const Positioned(
                left: 12,
                top: 12,
                child: SizedBox(
                  width: 6,
                  height: 1.5,
                  child: ColoredBox(color: ElyraColors.tealText),
                ),
              ),
              const Positioned(
                left: 12,
                top: 16,
                child: SizedBox(
                  width: 6,
                  height: 1.5,
                  child: ColoredBox(color: ElyraColors.tealText),
                ),
              ),
            ],
          ),
        );
      case ElyraMoreGlyphKind.quotaStaff:
        return Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: peopleBg,
            shape: BoxShape.circle,
          ),
          child: Stack(
            children: [
              Positioned(
                left: 11.5,
                top: 8,
                child: Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: peopleMain,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Positioned(
                left: 8.5,
                top: 16.5,
                child: Container(
                  width: 13,
                  height: 7,
                  decoration: BoxDecoration(
                    color: peopleMain,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ],
          ),
        );
      case ElyraMoreGlyphKind.outlets:
        return _tile(
          accentSoft,
          [
            Positioned(
              left: 10.5,
              top: 17,
              child: Container(
                width: 13,
                height: 8,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(2),
                  ),
                  border: Border.all(color: accentStroke, width: 1.5),
                ),
              ),
            ),
            Positioned(
              left: 9,
              top: 10,
              child: Container(
                width: 16,
                height: 9,
                decoration: BoxDecoration(
                  color: accentFill,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(2.5),
                    bottom: Radius.circular(1),
                  ),
                ),
              ),
            ),
          ],
        );
      case ElyraMoreGlyphKind.staff:
        return _tile(
          peopleBg,
          [
            Positioned(
              left: 19.5,
              top: 12,
              child: Container(
                width: 5,
                height: 5,
                decoration: BoxDecoration(
                  color: peopleSub,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              left: 18,
              top: 18.5,
              child: Container(
                width: 8.5,
                height: 5,
                decoration: BoxDecoration(
                  color: peopleSub,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(3),
                    bottom: Radius.circular(1.5),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 10,
              top: 10,
              child: Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: peopleMain,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              left: 7.5,
              top: 17.5,
              child: Container(
                width: 11,
                height: 6,
                decoration: BoxDecoration(
                  color: peopleMain,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(4),
                    bottom: Radius.circular(2),
                  ),
                ),
              ),
            ),
          ],
        );
      case ElyraMoreGlyphKind.attendance:
        return _tile(
          ElyraColors.tealSoft,
          [
            Positioned(
              left: 10,
              top: 11.5,
              child: Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(3),
                  border: Border.all(color: ElyraColors.tealText, width: 1.6),
                ),
              ),
            ),
            Positioned(
              left: 13.5,
              top: 9.2,
              child: Container(
                width: 1.6,
                height: 3.6,
                decoration: BoxDecoration(
                  color: ElyraColors.tealText,
                  borderRadius: BorderRadius.circular(0.8),
                ),
              ),
            ),
            Positioned(
              left: 18.9,
              top: 9.2,
              child: Container(
                width: 1.6,
                height: 3.6,
                decoration: BoxDecoration(
                  color: ElyraColors.tealText,
                  borderRadius: BorderRadius.circular(0.8),
                ),
              ),
            ),
            const Positioned(
              left: 10,
              top: 15,
              child: SizedBox(
                width: 14,
                height: 1.3,
                child: ColoredBox(color: ElyraColors.tealText),
              ),
            ),
            const Positioned(
              left: 14.5,
              top: 18,
              child: ElyraVector(
                ref: 30,
                width: 5,
                height: 4.2,
                strokeColor: ElyraColors.tealText,
                strokeWidth: 1.6,
              ),
            ),
          ],
        );
      case ElyraMoreGlyphKind.printers:
        return _tile(
          ElyraColors.tealSoft,
          [
            Positioned(
              left: 12,
              top: 9.5,
              child: Container(
                width: 10,
                height: 6,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(1.5),
                  ),
                  border: Border.all(color: ElyraColors.tealText, width: 1.4),
                ),
              ),
            ),
            Positioned(
              left: 9,
              top: 14,
              child: Container(
                width: 16,
                height: 8,
                decoration: BoxDecoration(
                  color: ElyraColors.teal,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Positioned(
              left: 12,
              top: 19,
              child: Container(
                width: 10,
                height: 6,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(1.5),
                  ),
                  border: Border.all(color: ElyraColors.tealText, width: 1.2),
                ),
              ),
            ),
          ],
        );
      case ElyraMoreGlyphKind.payments:
        return _tile(
          peopleBg,
          [
            Positioned(
              left: 8.5,
              top: 11,
              child: Container(
                width: 17,
                height: 12,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2.5),
                  border: Border.all(color: peopleMain, width: 1.6),
                ),
              ),
            ),
            Positioned(
              left: 8.5,
              top: 14,
              child: SizedBox(
                width: 17,
                height: 2.4,
                child: ColoredBox(color: peopleMain),
              ),
            ),
            Positioned(
              left: 11,
              top: 19,
              child: Container(
                width: 4.5,
                height: 2,
                decoration: BoxDecoration(
                  color: peopleMain,
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
            ),
          ],
        );
      case ElyraMoreGlyphKind.taxes:
        return _tile(
          accentSoft,
          [
            Positioned(
              left: 9.5,
              top: 9.5,
              child: Container(
                width: 15,
                height: 15,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(3.5),
                  border: Border.all(color: taxStroke, width: 1.6),
                ),
                child: Text(
                  '%',
                  style: ElyraText.body(
                    size: 9.5,
                    weight: FontWeight.w800,
                    color: taxStroke,
                    height: 1,
                  ),
                ),
              ),
            ),
          ],
        );
      case ElyraMoreGlyphKind.help:
        return _tile(
          const Color(0xFFF2F3F5),
          [
            Positioned(
              left: 9,
              top: 9,
              child: Container(
                width: 16,
                height: 16,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFF374151), width: 1.6),
                ),
                child: Text(
                  '?',
                  style: ElyraText.body(
                    size: 10.5,
                    weight: FontWeight.w800,
                    color: const Color(0xFF374151),
                    height: 1,
                  ),
                ),
              ),
            ),
          ],
        );
      case ElyraMoreGlyphKind.settings:
        return _tile(
          const Color(0xFFEEF0F4),
          [
            Positioned(
              left: 10,
              top: 10,
              child: Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFF1F2937), width: 2.6),
                ),
              ),
            ),
            for (final (lx, ly) in const [
              (15.5, 7.8),
              (15.5, 23.2),
              (7.8, 15.5),
              (23.2, 15.5),
            ])
              Positioned(
                left: lx,
                top: ly,
                child: Container(
                  width: 3,
                  height: 3,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1F2937),
                    borderRadius: BorderRadius.circular(1),
                  ),
                ),
              ),
          ],
        );
    }
  }

  Widget _tile(Color bg, List<Widget> children) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(11),
      ),
      child: Stack(children: children),
    );
  }
}

/// Exact `Orders` payment icon tiles from FigCraft `510` (`542`, `554`, `563`, `573`).
class ElyraOrderPayTile extends StatelessWidget {
  final String kind; // 'qris' | 'cash' | 'card' | 'refund'

  const ElyraOrderPayTile({super.key, required this.kind});

  @override
  Widget build(BuildContext context) {
    switch (kind) {
      case 'cash':
        return Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: ElyraColors.amberSoft,
            borderRadius: BorderRadius.circular(16),
          ),
          alignment: Alignment.center,
          child: Container(
            width: 22,
            height: 14,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: ElyraColors.amber,
              borderRadius: BorderRadius.circular(3),
              border: Border.all(color: ElyraColors.amberDeep, width: 1.5),
            ),
            child: Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: ElyraColors.amberSoft,
                shape: BoxShape.circle,
                border: Border.all(color: ElyraColors.amberDeep, width: 1.3),
              ),
            ),
          ),
        );
      case 'card':
        return Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: ElyraColors.tealSoft,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Stack(
            children: [
              Positioned(
                left: 13,
                top: 16.5,
                child: Container(
                  width: 22,
                  height: 15,
                  decoration: BoxDecoration(
                    color: ElyraColors.teal,
                    borderRadius: BorderRadius.circular(3),
                    border: Border.all(color: ElyraColors.tealText, width: 1.4),
                  ),
                ),
              ),
              const Positioned(
                left: 13,
                top: 20.5,
                child: SizedBox(
                  width: 22,
                  height: 3,
                  child: ColoredBox(color: ElyraColors.tealText),
                ),
              ),
            ],
          ),
        );
      case 'refund':
        return Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: ElyraColors.dangerSoft,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Stack(
            children: [
              Positioned(
                left: 15,
                top: 15,
                child: Container(
                  width: 18,
                  height: 18,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(
                      color: const Color(0xFFB91C1C),
                      width: 2.0,
                    ),
                  ),
                  child: const ElyraVector(
                    ref: 9,
                    width: 8,
                    height: 6,
                    strokeColor: Color(0xFFB91C1C),
                    strokeWidth: 1.8,
                  ),
                ),
              ),
            ],
          ),
        );
      default:
        // QRIS 4-square tile (`542`)
        return Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: ElyraColors.plumSoft,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Stack(
            children: [
              Positioned(
                left: 15,
                top: 15,
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: ElyraColors.plum, width: 2.0),
                  ),
                ),
              ),
              for (final (lx, ly, sz) in const [
                (18.5, 18.5, 5.0),
                (24.5, 18.5, 5.0),
                (18.5, 24.5, 5.0),
                (26.5, 26.5, 3.0),
              ])
                Positioned(
                  left: lx,
                  top: ly,
                  child: Container(
                    width: sz,
                    height: sz,
                    decoration: BoxDecoration(
                      color: ElyraColors.plum,
                      borderRadius: BorderRadius.circular(1),
                    ),
                  ),
                ),
            ],
          ),
        );
    }
  }
}

/// FigCraft `Task Icon Tile` package box with alert dot (plan-themed).
class ElyraInventoryBoxGlyph extends StatelessWidget {
  final Color accent;
  final Color softBg;
  final Color strokeColor;

  const ElyraInventoryBoxGlyph({
    super.key,
    required this.accent,
    this.softBg = ElyraColors.amberSoft,
    this.strokeColor = ElyraColors.amberDeep,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        color: softBg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          Center(
            child: Container(
              width: 28,
              height: 24,
              decoration: BoxDecoration(
                color: accent,
                borderRadius: BorderRadius.circular(5),
                border: Border.all(color: strokeColor, width: 1.6),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: 4,
                    left: 0,
                    right: 0,
                    child: Container(height: 4, color: strokeColor),
                  ),
                  Positioned(
                    top: 0,
                    left: 9,
                    child: Container(
                      width: 6,
                      height: 6,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 10,
            right: 8,
            child: Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: ElyraColors.danger,
                shape: BoxShape.circle,
                border: Border.all(color: softBg, width: 2),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// FigCraft minimalist product card illustrations (`Products 388`).
class ElyraProductArt extends StatelessWidget {
  final String name;
  final Color tint;
  final double? size;

  const ElyraProductArt({
    super.key,
    required this.name,
    required this.tint,
    this.size = 56,
  });

  @override
  Widget build(BuildContext context) {
    final lower = name.toLowerCase();
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: tint,
        borderRadius: BorderRadius.circular(16),
      ),
      alignment: Alignment.center,
      child: LayoutBuilder(
        builder: (_, c) {
          final dim = (c.maxWidth < c.maxHeight ? c.maxWidth : c.maxHeight)
              .clamp(24.0, 96.0);
          return CustomPaint(
            size: Size(dim * 0.62, dim * 0.62),
            painter: _ProductArtPainter(lower),
          );
        },
      ),
    );
  }
}

class _ProductArtPainter extends CustomPainter {
  final String name;

  _ProductArtPainter(this.name);

  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width;
    final h = s.height;
    if (name.contains('croissant')) {
      final p = Paint()..color = const Color(0xFFD97706);
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(w * 0.5, h * 0.52),
          width: w * 0.88,
          height: h * 0.44,
        ),
        p,
      );
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(w * 0.5, h * 0.46),
          width: w * 0.48,
          height: h * 0.36,
        ),
        Paint()..color = const Color(0xFFFDB026),
      );
    } else if (name.contains('espresso')) {
      final brown = Paint()..color = const Color(0xFF4B2E2B);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(w * 0.12, h * 0.72, w * 0.76, h * 0.12),
          const Radius.circular(4),
        ),
        brown,
      );
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          Rect.fromLTWH(w * 0.22, h * 0.32, w * 0.52, h * 0.38),
          bottomLeft: const Radius.circular(12),
          bottomRight: const Radius.circular(12),
          topLeft: const Radius.circular(3),
          topRight: const Radius.circular(3),
        ),
        brown,
      );
      canvas.drawArc(
        Rect.fromLTWH(w * 0.64, h * 0.40, w * 0.22, h * 0.20),
        -1.4,
        2.8,
        false,
        Paint()
          ..color = const Color(0xFF4B2E2B)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.6,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(w * 0.34, h * 0.16, w * 0.26, h * 0.08),
          const Radius.circular(2),
        ),
        Paint()..color = const Color(0xFFD7BFC8),
      );
    } else if (name.contains('matcha')) {
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          Rect.fromLTWH(w * 0.22, h * 0.24, w * 0.56, h * 0.62),
          topLeft: const Radius.circular(6),
          topRight: const Radius.circular(6),
          bottomLeft: const Radius.circular(12),
          bottomRight: const Radius.circular(12),
        ),
        Paint()..color = ElyraColors.teal,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(w * 0.18, h * 0.20, w * 0.64, h * 0.10),
          const Radius.circular(4),
        ),
        Paint()..color = const Color(0xFF0F766E),
      );
      canvas.drawCircle(
        Offset(w * 0.5, h * 0.11),
        2.5,
        Paint()..color = ElyraColors.tealText,
      );
    } else {
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          Rect.fromLTWH(w * 0.22, h * 0.22, w * 0.56, h * 0.64),
          topLeft: const Radius.circular(4),
          topRight: const Radius.circular(4),
          bottomLeft: const Radius.circular(12),
          bottomRight: const Radius.circular(12),
        ),
        Paint()..color = const Color(0xFFB45309),
      );
      canvas.drawRect(
        Rect.fromLTWH(w * 0.22, h * 0.42, w * 0.56, h * 0.18),
        Paint()..color = const Color(0xFFFDB026),
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(w * 0.16, h * 0.20, w * 0.68, h * 0.10),
          const Radius.circular(4),
        ),
        Paint()..color = const Color(0xFF9A3412),
      );
      canvas.drawCircle(
        Offset(w * 0.5, h * 0.11),
        2.2,
        Paint()..color = const Color(0xFF9A3412),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ProductArtPainter old) => old.name != name;
}

/// Custom Bottom Nav icon where active tab fills with accent color inside a
/// crisp black outline (`vecRef=5` for Home house, matching FigCraft).
class ElyraNavIcon extends StatelessWidget {
  final int index;
  final bool active;
  final Color accent;
  final bool isStaff;

  const ElyraNavIcon({
    super.key,
    required this.index,
    required this.active,
    required this.accent,
    this.isStaff = false,
  });

  @override
  Widget build(BuildContext context) {
    final fill = active ? accent : Colors.transparent;
    const stroke = ElyraColors.textPrimary;
    if (!isStaff && index == 0) {
      return SizedBox(
        width: 24,
        height: 24,
        child: Padding(
          padding: const EdgeInsets.only(left: 2.5, top: 2.5),
          child: Align(
            alignment: Alignment.topLeft,
            child: ElyraVector(
              ref: 5,
              width: 19,
              height: 18,
              fillColor: active ? accent : null,
              strokeColor: stroke,
              strokeWidth: 1.8,
            ),
          ),
        ),
      );
    }
    return SizedBox(
      width: 24,
      height: 24,
      child: CustomPaint(
        painter: _NavIconPainter(
          index: index,
          fill: fill,
          stroke: stroke,
          strokeWidth: 1.7,
          isStaff: isStaff,
        ),
      ),
    );
  }
}

class _NavIconPainter extends CustomPainter {
  final int index;
  final Color fill;
  final Color stroke;
  final double strokeWidth;
  final bool isStaff;

  _NavIconPainter({
    required this.index,
    required this.fill,
    required this.stroke,
    required this.strokeWidth,
    required this.isStaff,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final s = Paint()
      ..color = stroke
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    final f = Paint()..color = fill;

    if ((!isStaff && index == 1) || (isStaff && index == 0)) {
      if (isStaff) {
        final r = RRect.fromRectAndRadius(
          const Rect.fromLTWH(4.5, 3, 15, 18),
          const Radius.circular(3.5),
        );
        if (fill != Colors.transparent) canvas.drawRRect(r, f);
        canvas.drawRRect(r, s);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            const Rect.fromLTWH(7.5, 6, 9, 4),
            const Radius.circular(1),
          ),
          s,
        );
        for (final y in [13.5, 17.0]) {
          for (final x in [8.5, 12.0, 15.5]) {
            canvas.drawCircle(Offset(x, y), 1.0, Paint()..color = stroke);
          }
        }
      } else {
        // Products box (363..365): 18×17 cr3.5 at (3,3.5), flap y=9 h1.6, handle (9,13 6×1.8)
        final r = RRect.fromRectAndRadius(
          Rect.fromLTWH(3 + strokeWidth / 2, 3.5 + strokeWidth / 2,
              18 - strokeWidth, 17 - strokeWidth),
          const Radius.circular(3.5),
        );
        if (fill != Colors.transparent) canvas.drawRRect(r, f);
        canvas.drawRRect(r, s);
        canvas.drawRect(const Rect.fromLTWH(3, 9, 18, 1.6), Paint()..color = stroke);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            const Rect.fromLTWH(9, 13, 6, 1.8),
            const Radius.circular(1),
          ),
          Paint()..color = stroke,
        );
      }
    } else if ((!isStaff && index == 2) || (isStaff && index == 1)) {
      // Order sheet (369..372): 16×19 cr3 at (4,2.5); lines 8/8/5 × 1.6 at y 8/12/16
      final r = RRect.fromRectAndRadius(
        Rect.fromLTWH(4 + strokeWidth / 2, 2.5 + strokeWidth / 2,
            16 - strokeWidth, 19 - strokeWidth),
        const Radius.circular(3),
      );
      if (fill != Colors.transparent) canvas.drawRRect(r, f);
      canvas.drawRRect(r, s);
      final lp = Paint()..color = stroke;
      for (final (y, w) in const [(8.0, 8.0), (12.0, 8.0), (16.0, 5.0)]) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(8, y, w, 1.6),
            const Radius.circular(0.8),
          ),
          lp,
        );
      }
    } else if (!isStaff && index == 3) {
      // Report card (376..379): 18×18 cr3 at (3,3); bars 2.5 wide
      final r = RRect.fromRectAndRadius(
        Rect.fromLTWH(3 + strokeWidth / 2, 3 + strokeWidth / 2,
            18 - strokeWidth, 18 - strokeWidth),
        const Radius.circular(3),
      );
      if (fill != Colors.transparent) canvas.drawRRect(r, f);
      canvas.drawRRect(r, s);
      final bp = Paint()..color = stroke;
      for (final (x, y, h) in const [
        (7.5, 12.5, 5.0),
        (11.5, 8.5, 9.0),
        (15.5, 11.0, 6.5),
      ]) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(x, y, 2.5, h),
            const Radius.circular(0.8),
          ),
          bp,
        );
      }
    } else if (isStaff && index == 2) {
      if (fill != Colors.transparent) {
        canvas.drawCircle(const Offset(12, 12), 8.5, f);
      }
      canvas.drawCircle(const Offset(12, 12), 8.5, s);
      canvas.drawLine(const Offset(12, 7.5), const Offset(12, 12), s);
      canvas.drawLine(const Offset(12, 12), const Offset(15.5, 13.8), s);
    } else if (isStaff && index == 3) {
      final r = RRect.fromRectAndRadius(
        const Rect.fromLTWH(4, 5, 16, 15.5),
        const Radius.circular(3),
      );
      if (fill != Colors.transparent) canvas.drawRRect(r, f);
      canvas.drawRRect(r, s);
      canvas.drawLine(const Offset(8.5, 3), const Offset(8.5, 6.5), s);
      canvas.drawLine(const Offset(15.5, 3), const Offset(15.5, 6.5), s);
      canvas.drawPath(
        Path()
          ..moveTo(8.5, 13.2)
          ..lineTo(11, 15.7)
          ..lineTo(15.8, 10.7),
        s,
      );
    } else if (isStaff && index == 4) {
      if (fill != Colors.transparent) {
        canvas.drawCircle(const Offset(12, 8), 3.6, f);
      }
      canvas.drawCircle(const Offset(12, 8), 3.6, s);
      final body = Path()
        ..moveTo(5, 20)
        ..quadraticBezierTo(5, 14.5, 12, 14.5)
        ..quadraticBezierTo(19, 14.5, 19, 20);
      if (fill != Colors.transparent) canvas.drawPath(body, f);
      canvas.drawPath(body, s);
    } else {
      // More dots (383..385): 7×7 rings at x 1 / 8.5 / 16, y 8.5
      for (final x in const [1.0, 8.5, 16.0]) {
        final c = Offset(x + 3.5, 12);
        if (fill != Colors.transparent) canvas.drawCircle(c, 3.5, f);
        canvas.drawCircle(c, 3.5 - strokeWidth / 2, s);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _NavIconPainter old) =>
      old.index != index || old.fill != fill || old.stroke != stroke;
}

/// Shared bottom navigation bar matching FigCraft `Bottom Navigation Bar`
/// (`354`): 402×100, `cr=[24,24,0,0]`, shadow (0,-4,16,#000@0.07), items row
/// at y=12 (h=56, padding 6), each tab 78 wide with icon at y=7, label y=35.
class ElyraBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final List<String> labels;
  final Color accent;
  final ValueChanged<int> onSelect;
  final bool isStaff;

  const ElyraBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.labels,
    required this.accent,
    required this.onSelect,
    this.isStaff = false,
  });

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom < 34.0
        ? 34.0
        : MediaQuery.paddingOf(context).bottom;
    return Container(
      height: 66 + bottomInset,
      decoration: const BoxDecoration(
        color: ElyraColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: ElyraShadows.bottomNav,
      ),
      padding: const EdgeInsets.fromLTRB(6, 12, 6, 0),
      alignment: Alignment.topCenter,
      child: SizedBox(
        height: 56,
        child: Row(
          children: List.generate(labels.length, (i) {
            final active = i == selectedIndex;
            return Expanded(
              child: InkWell(
                onTap: () => onSelect(i),
                child: Column(
                  children: [
                    const SizedBox(height: 7),
                    ElyraNavIcon(
                      index: i,
                      active: active,
                      accent: accent,
                      isStaff: isStaff,
                    ),
                    const SizedBox(height: 4),
                    SizedBox(
                      height: 14,
                      child: Text(
                        labels[i],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: ElyraText.body(
                          size: 11,
                          weight: active ? FontWeight.w700 : FontWeight.w400,
                          color: active
                              ? ElyraColors.textPrimary
                              : ElyraColors.textSecondary,
                          height: 14 / 11,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
