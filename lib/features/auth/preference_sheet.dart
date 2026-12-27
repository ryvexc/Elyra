import 'package:flutter/material.dart';
import '../../core/state/elyra_scope.dart';
import '../../core/theme/elyra_plan.dart';
import '../../core/theme/elyra_tokens.dart';
import '../../shared/widgets/elyra_sheet.dart';

/// Matches FigCraft Frame `Login Screen - Preference Clicked` (80)
/// and `Register Screen - Plan Change Clicked` (1005).
Future<void> showPreferenceDrawer(BuildContext context) {
  return showElyraDrawer<void>(
    context: context,
    showHandle: true,
    topRadius: 40,
    horizontalPadding: 18,
    topPadding: 11,
    bottomPadding: 30,
    handleWidth: 36,
    handleColor: const Color(0xFFBDBDBD),
    handleBottomGap: 29,
    barrierColor: const Color(0x54000000),
    builder: (ctx) => const _PreferenceDrawerBody(),
  );
}

class _PreferenceDrawerBody extends StatelessWidget {
  const _PreferenceDrawerBody();

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final activePlan = store.plan;
    final isShort = MediaQuery.sizeOf(context).height < 780;
    final cardGap = isShort ? 12.0 : 18.0;
    final mascotSize = isShort ? 96.0 : 114.0;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Choose your preference',
          textAlign: TextAlign.center,
          style: ElyraText.body(
            size: 20,
            weight: FontWeight.w700,
            color: ElyraColors.textDarkSoft,
            height: 1.25,
          ),
        ),
        SizedBox(height: isShort ? 16 : 24),
        _MascotPlanCard(
          plan: ElyraPlan.standard,
          title: 'Elyra',
          mascotSize: mascotSize,
          selected: activePlan == ElyraPlan.standard,
          description: const [
            ('Rp 25.000/month', true),
            (' for growing stores. Manage sales, ', false),
            ('receipts, inventory, and team shifts', true),
            (' effortlessly in one POS.', false),
          ],
          onTap: () {
            store.setPlan(ElyraPlan.standard);
            Navigator.of(context).pop();
          },
        ),
        SizedBox(height: cardGap),
        _MascotPlanCard(
          plan: ElyraPlan.pro,
          title: 'Elyra Pro',
          mascotSize: mascotSize,
          selected: activePlan == ElyraPlan.pro,
          description: const [
            ('Rp 100.000/month', true),
            (' for multi-outlet brands. Unlock ', false),
            ('real-time analytics', true),
            (', advanced stock, loyalty, and priority support.', false),
          ],
          onTap: () {
            store.setPlan(ElyraPlan.pro);
            Navigator.of(context).pop();
          },
        ),
        SizedBox(height: cardGap),
        _MascotPlanCard(
          plan: ElyraPlan.lite,
          title: 'Elyra Lite',
          mascotSize: mascotSize,
          selected: activePlan == ElyraPlan.lite,
          description: const [
            ('Free forever', true),
            (
              ' for solo sellers & pop-ups. Start taking orders, digital receipts, and ',
              false,
            ),
            ('daily sales recaps', true),
            (' in minutes.', false),
          ],
          onTap: () {
            store.setPlan(ElyraPlan.lite);
            Navigator.of(context).pop();
          },
        ),
        SizedBox(height: isShort ? 20 : 34),
        Center(
          child: InkWell(
            onTap: () => Navigator.of(context).pop(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Sign In Instead',
                    style: ElyraText.body(
                      size: 16,
                      weight: FontWeight.w700,
                      color: ElyraColors.textPrimary,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Container(
                    width: 120,
                    height: 2,
                    color: activePlan == ElyraPlan.standard
                        ? const Color(0xFFF5B547)
                        : activePlan.accent,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _MascotPlanCard extends StatelessWidget {
  final ElyraPlan plan;
  final String title;
  final double mascotSize;
  final bool selected;
  final List<(String, bool)> description;
  final VoidCallback onTap;

  const _MascotPlanCard({
    required this.plan,
    required this.title,
    required this.mascotSize,
    required this.selected,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final borderColor =
        plan == ElyraPlan.standard ? const Color(0xFFF5B547) : plan.accent;

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x11000000),
            offset: Offset(0, 4),
            blurRadius: 18,
          ),
        ],
      ),
      child: Material(
        color: ElyraColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: selected
              ? BorderSide(color: borderColor, width: 2)
              : BorderSide.none,
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Container(
            constraints: BoxConstraints(minHeight: mascotSize + 44),
            padding: const EdgeInsets.fromLTRB(10, 18, 18, 18),
            child: Row(
              children: [
                SizedBox(
                  width: mascotSize,
                  height: mascotSize,
                  child: Image.asset(
                    plan.mascotAsset,
                    fit: BoxFit.contain,
                    errorBuilder: (_, _, _) => Icon(
                      Icons.storefront_rounded,
                      size: 50,
                      color: plan.accent,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: ElyraText.body(
                          size: 16,
                          weight: FontWeight.w700,
                          color: ElyraColors.textPrimary,
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 8),
                      RichText(
                        text: TextSpan(
                          style: ElyraText.body(
                            size: 13.5,
                            color: const Color(0xFF222222),
                            height: 20 / 13.5,
                          ),
                          children: [
                            for (final part in description)
                              TextSpan(
                                text: part.$1,
                                style: part.$2
                                    ? TextStyle(
                                        color: plan.accentText,
                                        fontWeight: FontWeight.w700,
                                      )
                                    : null,
                              ),
                          ],
                        ),
                      ),
                    ],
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
