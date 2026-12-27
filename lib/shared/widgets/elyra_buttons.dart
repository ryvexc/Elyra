import 'package:flutter/material.dart';
import '../../core/theme/elyra_plan.dart';
import '../../core/theme/elyra_tokens.dart';
import 'elyra_figcraft_vectors.dart';
import 'elyra_icons.dart';

class ElyraPrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final Color bg;
  final Color fg;
  final Color? trailingColor;
  final IconData? icon;
  final IconData? trailingIcon;
  final double height;
  final double fontSize;
  final bool fullWidth;
  final bool showShadow;

  const ElyraPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    required this.bg,
    required this.fg,
    this.trailingColor,
    this.icon,
    this.trailingIcon,
    this.height = 54,
    this.fontSize = 15,
    this.fullWidth = true,
    this.showShadow = true,
  });

  factory ElyraPrimaryButton.plan({
    Key? key,
    required ElyraPlan plan,
    required String label,
    required VoidCallback? onPressed,
    IconData? icon,
    IconData? trailingIcon,
    double height = 54,
    double fontSize = 15,
    bool fullWidth = true,
    bool showShadow = true,
  }) =>
      ElyraPrimaryButton(
        key: key,
        label: label,
        onPressed: onPressed,
        bg: plan.accent,
        fg: plan.onAccent,
        icon: icon,
        trailingIcon: trailingIcon,
        height: height,
        fontSize: fontSize,
        fullWidth: fullWidth,
        showShadow: showShadow,
      );

  factory ElyraPrimaryButton.dark({
    Key? key,
    required String label,
    required VoidCallback? onPressed,
    Color? arrowColor,
    IconData? icon,
    IconData? trailingIcon,
    double height = 54,
    double fontSize = 15,
    bool fullWidth = true,
    bool showShadow = true,
  }) =>
      ElyraPrimaryButton(
        key: key,
        label: label,
        onPressed: onPressed,
        bg: ElyraColors.dark,
        fg: Colors.white,
        trailingColor: arrowColor,
        icon: icon,
        trailingIcon: trailingIcon,
        height: height,
        fontSize: fontSize,
        fullWidth: fullWidth,
        showShadow: showShadow,
      );

  @override
  Widget build(BuildContext context) {
    final shadow = !showShadow || onPressed == null
        ? null
        : bg == ElyraColors.dark
            ? ElyraShadows.hero
            : ElyraShadows.tintedGlow(bg, alpha: 0.30);

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(ElyraRadii.pill),
        boxShadow: shadow,
      ),
      child: SizedBox(
        height: height,
        width: fullWidth ? double.infinity : null,
        child: Material(
          color: onPressed == null ? bg.withValues(alpha: 0.45) : bg,
          borderRadius: BorderRadius.circular(ElyraRadii.pill),
          child: InkWell(
            borderRadius: BorderRadius.circular(ElyraRadii.pill),
            onTap: onPressed,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 18, color: fg),
                    const SizedBox(width: 8),
                  ],
                  Flexible(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: ElyraText.body(
                        size: fontSize,
                        weight: FontWeight.w700,
                        color: fg,
                      ),
                    ),
                  ),
                  if (trailingIcon != null) ...[
                    const SizedBox(width: 8),
                    trailingIcon == Icons.arrow_forward_rounded
                        ? ElyraForwardArrow(color: trailingColor ?? fg)
                        : Icon(
                            trailingIcon,
                            size: 18,
                            color: trailingColor ?? fg,
                          ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ElyraOutlineButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final Widget? leading;
  final Color bg;
  final Color borderColor;
  final Color fg;
  final double height;
  final bool fullWidth;

  const ElyraOutlineButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.leading,
    this.bg = ElyraColors.surface,
    this.borderColor = ElyraColors.border,
    this.fg = ElyraColors.textDarkSoft,
    this.height = 48,
    this.fullWidth = true,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: fullWidth ? double.infinity : null,
      child: Material(
        color: bg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ElyraRadii.pill),
          side: BorderSide(color: borderColor),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(ElyraRadii.pill),
          onTap: onPressed,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (leading != null) ...[
                  leading!,
                  const SizedBox(width: 8),
                ] else if (icon != null) ...[
                  Icon(icon, size: 18, color: fg),
                  const SizedBox(width: 8),
                ],
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: ElyraText.body(
                      size: 13.5,
                      weight: FontWeight.w600,
                      color: fg,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SlideToConfirmBar extends StatefulWidget {
  final String label;
  final ElyraPlan plan;
  final VoidCallback onConfirmed;

  const SlideToConfirmBar({
    super.key,
    required this.label,
    required this.plan,
    required this.onConfirmed,
  });

  @override
  State<SlideToConfirmBar> createState() => _SlideToConfirmBarState();
}

class _SlideToConfirmBarState extends State<SlideToConfirmBar> {
  double _dragX = 0;
  bool _confirmed = false;

  @override
  Widget build(BuildContext context) {
    const height = 60.0;
    const knobSize = 48.0;
    const pad = 6.0;

    return LayoutBuilder(
      builder: (context, constraints) {
        final maxDrag =
            (constraints.maxWidth - knobSize - pad * 2).clamp(1.0, 2000.0);
        final clampedX = _dragX.clamp(0.0, maxDrag);
        final progress = clampedX / maxDrag;

        return DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(ElyraRadii.pill),
            boxShadow: ElyraShadows.hero,
          ),
          child: Container(
            height: height,
            decoration: BoxDecoration(
              color: ElyraColors.dark,
              borderRadius: BorderRadius.circular(ElyraRadii.pill),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned(
                  left: 0,
                  top: 0,
                  bottom: 0,
                  width: knobSize + pad * 2 + clampedX,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: widget.plan.accent.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(ElyraRadii.pill),
                    ),
                  ),
                ),
                Opacity(
                  opacity: (1 - progress * 1.2).clamp(0.0, 1.0),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 62),
                    child: Text(
                      _confirmed ? 'Confirmed!' : widget.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: ElyraText.body(
                        size: 14.5,
                        weight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 20,
                  child: ElyraVector(
                    ref: 27,
                    width: 12,
                    height: 12,
                    strokeColor: widget.plan.accentOnDark,
                    strokeWidth: 2.0,
                  ),
                ),
                Positioned(
                  left: pad + clampedX,
                  top: pad,
                  child: GestureDetector(
                    onHorizontalDragUpdate: (details) {
                      if (_confirmed) return;
                      setState(() => _dragX += details.delta.dx);
                    },
                    onHorizontalDragEnd: (_) {
                      if (_confirmed) return;
                      if (_dragX >= maxDrag * 0.78) {
                        setState(() {
                          _dragX = maxDrag;
                          _confirmed = true;
                        });
                        widget.onConfirmed();
                      } else {
                        setState(() => _dragX = 0);
                      }
                    },
                    onTap: () {
                      if (_confirmed) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content:
                              Text('Drag the knob to the right to confirm.'),
                          duration: Duration(seconds: 1),
                        ),
                      );
                    },
                    child: Container(
                      width: knobSize,
                      height: knobSize,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: widget.plan.accent,
                        shape: BoxShape.circle,
                        boxShadow: ElyraShadows.tintedGlow(
                          widget.plan.accent,
                          alpha: 0.40,
                        ),
                      ),
                      child: _confirmed
                          ? ElyraCheckTick(
                              color: widget.plan.onAccent,
                              width: 12,
                            )
                          : ElyraVector(
                              ref: 26,
                              width: 14,
                              height: 12,
                              strokeColor: widget.plan.onAccent,
                              strokeWidth: 2.2,
                            ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
