import 'package:flutter/material.dart';
import '../../core/state/elyra_scope.dart';
import '../../core/theme/elyra_plan.dart';
import '../../core/theme/elyra_tokens.dart';
import '../../shared/widgets/elyra_brand_mark.dart';
import '../../shared/widgets/elyra_buttons.dart';
import '../../shared/widgets/elyra_sheet.dart';
import 'preference_sheet.dart';
import 'register_screen.dart';

/// Matches FigCraft Frame `Login Screen - Create Account Clicked` (3).
Future<void> showCreateAccountDrawer(BuildContext context) {
  return showElyraDrawer<void>(
    context: context,
    showHandle: false,
    topRadius: 40,
    horizontalPadding: 20,
    topPadding: 26,
    bottomPadding: 34,
    barrierColor: const Color(0x69000000),
    builder: (ctx) => const _CreateAccountDrawerBody(),
  );
}

class _CreateAccountDrawerBody extends StatelessWidget {
  const _CreateAccountDrawerBody();

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final nextAltPlan =
        plan == ElyraPlan.pro ? ElyraPlan.standard : ElyraPlan.pro;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: [
              Container(
                width: 26,
                height: 26,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: plan.accent,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  'i',
                  style: ElyraText.body(
                    size: 15,
                    weight: FontWeight.w700,
                    color: plan.onAccent,
                    height: 1,
                  ),
                ),
              ),
              const Spacer(),
              Material(
                color: const Color(0xFFF0F0F0),
                shape: const CircleBorder(),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () => Navigator.of(context).pop(),
                  child: const SizedBox(
                    width: 30,
                    height: 30,
                    child: Icon(
                      Icons.close_rounded,
                      size: 16,
                      color: Color(0xFF5E5E5E),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        ElyraBrandMark(
          size: 76,
          radius: 24,
          background: ElyraColors.dark,
          letterColor: plan.accentOnDark,
          boxShadow: ElyraShadows.hero,
        ),
        const SizedBox(height: 38),
        Text(
          "You're about to create an\nElyra account",
          textAlign: TextAlign.center,
          style: ElyraText.body(
            size: 21,
            weight: FontWeight.w700,
            color: ElyraColors.textPrimary,
            height: 28 / 21,
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: ElyraText.body(
                size: 14,
                color: ElyraColors.textLabel,
                height: 21 / 14,
              ),
              children: [
                const TextSpan(text: 'Just letting you know that '),
                TextSpan(
                  text: plan.displayName,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: ElyraColors.textPrimary,
                  ),
                ),
                TextSpan(
                  text: plan == ElyraPlan.lite
                      ? ' is free forever. '
                      : ' is ${plan.priceLabel}/month. ',
                ),
                const TextSpan(text: 'You can still switch to '),
                const TextSpan(
                  text: 'Elyra Pro',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: ElyraColors.plum,
                  ),
                ),
                const TextSpan(text: ' or '),
                const TextSpan(
                  text: 'Elyra Lite',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: ElyraColors.tealText,
                  ),
                ),
                const TextSpan(text: ' before completing registration.'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 33),
        ElyraPrimaryButton(
          label: 'Create Elyra Account',
          bg: plan.accent,
          fg: plan == ElyraPlan.pro ? Colors.white : Colors.black,
          height: 52,
          showShadow: false,
          onPressed: () {
            final navigator = Navigator.of(context);
            navigator.pop();
            navigator.push(
              MaterialPageRoute(builder: (_) => const RegisterScreen()),
            );
          },
        ),
        const SizedBox(height: 31),
        InkWell(
          onTap: () {
            Navigator.of(context).pop();
            showPreferenceDrawer(context);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Switch to ${nextAltPlan.displayName}',
                  style: ElyraText.body(
                    size: 15,
                    weight: FontWeight.w700,
                    color: ElyraColors.textPrimary,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 3),
                Container(
                  width: 146,
                  height: 2,
                  color: plan == ElyraPlan.standard
                      ? const Color(0xFFF5B547)
                      : plan.accent,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
