import 'package:flutter/material.dart';
import '../../core/theme/elyra_plan.dart';
import '../../core/theme/elyra_tokens.dart';
import 'elyra_icons.dart';

/// Pure white softly-shadowed card matching FigCraft (no harsh 1px gray outline
/// unless explicitly highlighted with a semantic/selected border).
class ElyraCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color color;
  final Color? borderColor;
  final double borderWidth;
  final double radius;
  final List<BoxShadow>? shadows;
  final VoidCallback? onTap;

  const ElyraCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.color = ElyraColors.surface,
    this.borderColor,
    this.borderWidth = 1,
    this.radius = ElyraRadii.lg,
    this.shadows = ElyraShadows.card,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
      side: borderColor == null
          ? BorderSide.none
          : BorderSide(color: borderColor!, width: borderWidth),
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        boxShadow: (color == Colors.transparent || shadows == null)
            ? null
            : shadows,
      ),
      child: Material(
        color: color,
        shape: shape,
        clipBehavior: Clip.antiAlias,
        child: onTap == null
            ? Padding(padding: padding, child: child)
            : InkWell(
                onTap: onTap,
                child: Padding(padding: padding, child: child),
              ),
      ),
    );
  }
}

class ElyraIconBadge extends StatelessWidget {
  final IconData icon;
  final Color bg;
  final Color fg;
  final double size;
  final double radius;

  const ElyraIconBadge({
    super.key,
    required this.icon,
    required this.bg,
    required this.fg,
    this.size = 40,
    this.radius = 12,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Icon(icon, size: size * 0.5, color: fg),
    );
  }
}

class ElyraDotText extends StatelessWidget {
  final String text;
  final Color dotColor;
  final Color textColor;
  final double fontSize;
  final FontWeight weight;
  final double dotSize;

  const ElyraDotText({
    super.key,
    required this.text,
    required this.dotColor,
    required this.textColor,
    this.fontSize = 12,
    this.weight = FontWeight.w600,
    this.dotSize = 7,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: dotSize,
          height: dotSize,
          decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: ElyraText.body(
              size: fontSize,
              weight: weight,
              color: textColor,
              height: 1.1,
            ),
          ),
        ),
      ],
    );
  }
}

class ElyraPill extends StatelessWidget {
  final String label;
  final Color bg;
  final Color fg;
  final Color? borderColor;
  final IconData? icon;
  final EdgeInsetsGeometry padding;
  final double fontSize;

  const ElyraPill({
    super.key,
    required this.label,
    required this.bg,
    required this.fg,
    this.borderColor,
    this.icon,
    this.padding = const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    this.fontSize = 11,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(ElyraRadii.pill),
        border: borderColor == null ? null : Border.all(color: borderColor!),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[
            Icon(icon, size: fontSize + 2, color: fg),
            const SizedBox(width: 4),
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
                height: 1.1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ElyraPlanBadge extends StatelessWidget {
  final ElyraPlan requiredPlan;
  final bool compact;

  const ElyraPlanBadge({
    super.key,
    required this.requiredPlan,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final isPro = requiredPlan == ElyraPlan.pro;
    final fg = isPro ? ElyraColors.plum : ElyraColors.amberText;
    final bg = isPro ? ElyraColors.plumSoft : ElyraColors.amberSoft;
    final border = isPro
        ? ElyraColors.plum.withValues(alpha: 0.45)
        : ElyraColors.amber;
    return ElyraPill(
      label: requiredPlan.shortLabel.toUpperCase(),
      bg: bg,
      fg: fg,
      borderColor: border,
      fontSize: compact ? 9.5 : 10.5,
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 3 : 4,
      ),
    );
  }
}

class ElyraSectionHeader extends StatelessWidget {
  final String title;
  final Widget? trailing;

  const ElyraSectionHeader({
    super.key,
    required this.title,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title.toUpperCase(),
            style: ElyraText.label(
              size: 11,
              color: ElyraColors.textMuted,
              letterSpacing: 0.6,
            ),
          ),
        ),
        ?trailing,
      ],
    );
  }
}

class ElyraSubPageAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  final String? subtitle;
  final List<Widget>? actions;
  final VoidCallback? onBack;

  const ElyraSubPageAppBar({
    super.key,
    required this.title,
    this.subtitle,
    this.actions,
    this.onBack,
  });

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Container(
        height: 64,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            ElyraCircleBackButton(
              onTap: onBack ?? () => Navigator.of(context).maybePop(),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: ElyraText.h2(size: 19),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: ElyraText.body(
                        size: 11.5,
                        color: ElyraColors.textMuted,
                      ),
                    ),
                ],
              ),
            ),
            ...?actions,
          ],
        ),
      ),
    );
  }
}

class ElyraFilterPill extends StatelessWidget {
  final String label;
  final bool selected;
  final Color? selectedColor;
  final Color? selectedTextColor;
  final VoidCallback onTap;

  const ElyraFilterPill({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.selectedColor,
    this.selectedTextColor,
  });

  @override
  Widget build(BuildContext context) {
    final bg = selected ? (selectedColor ?? ElyraColors.dark) : ElyraColors.surface;
    final fg = selected
        ? (selectedTextColor ?? Colors.white)
        : ElyraColors.textDarkSoft;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        boxShadow: selected
            ? null
            : const [
                BoxShadow(
                  color: Color(0x10000000),
                  offset: Offset(0, 2),
                  blurRadius: 8,
                ),
              ],
      ),
      child: Material(
        color: bg,
        shape: const StadiumBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: 36,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Center(
                child: Text(
                  label,
                  maxLines: 1,
                  style: ElyraText.body(
                    size: 13,
                    weight: selected ? FontWeight.w600 : FontWeight.w500,
                    color: fg,
                    height: 1.1,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ElyraCircleBackButton extends StatelessWidget {
  final VoidCallback onTap;
  final bool dark;

  const ElyraCircleBackButton({
    super.key,
    required this.onTap,
    this.dark = false,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: dark ? null : ElyraShadows.card,
      ),
      child: Material(
        color: dark ? ElyraColors.darkTile : ElyraColors.surface,
        shape: CircleBorder(
          side: dark
              ? const BorderSide(color: ElyraColors.darkBorder)
              : BorderSide.none,
        ),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
        child: SizedBox(
          width: 40,
          height: 40,
          child: Center(
            child: ElyraBackArrow(
              color: dark ? Colors.white : ElyraColors.textPrimary,
            ),
          ),
        ),
        ),
      ),
    );
  }
}
