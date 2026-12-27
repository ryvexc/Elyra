import 'package:flutter/material.dart';
import '../../core/theme/elyra_tokens.dart';

class ElyraBrandMark extends StatelessWidget {
  final double size;
  final Color background;
  final Color letterColor;
  final double radius;
  final Border? border;
  final List<BoxShadow>? boxShadow;

  const ElyraBrandMark({
    super.key,
    this.size = 38,
    this.background = ElyraColors.dark,
    this.letterColor = ElyraColors.amber,
    this.radius = 12,
    this.border,
    this.boxShadow,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(radius),
        border: border,
        boxShadow: boxShadow,
      ),
      child: Text(
        'E',
        style: ElyraText.brand(
          size: size * 0.54,
          color: letterColor,
          height: 1.0,
        ),
      ),
    );
  }
}
