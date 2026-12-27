import 'package:flutter/material.dart';
import '../../core/theme/elyra_tokens.dart';
import 'elyra_buttons.dart';
import 'elyra_icons.dart';

/// Flush bottom-sheet drawer matching FigCraft frames (`3`, `80`, `5831`, `6041`, `6359`).
/// Zero outer horizontal/bottom margin, top-only 40px radius, safe-area padding inside.
Future<T?> showElyraDrawer<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool showHandle = true,
  double topRadius = 40,
  double horizontalPadding = 20,
  double? topPadding,
  double bottomPadding = 22,
  Color backgroundColor = ElyraColors.surface,
  Color barrierColor = const Color(0x66000000),
  Color handleColor = const Color(0xFFBDBDBD),
  double handleWidth = 36,
  double handleBottomGap = 16,
  BoxBorder? topBorder,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: false,
    backgroundColor: Colors.transparent,
    barrierColor: barrierColor,
    constraints: const BoxConstraints(maxWidth: 540),
    builder: (ctx) {
      final viewInsetsBottom = MediaQuery.viewInsetsOf(ctx).bottom;
      final safeBottom = MediaQuery.paddingOf(ctx).bottom;
      final resolvedTop = topPadding ?? (showHandle ? 11 : 26);

      return Padding(
        padding: EdgeInsets.only(bottom: viewInsetsBottom),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(topRadius)),
            border: topBorder,
            boxShadow: ElyraShadows.sheetTop,
          ),
          clipBehavior: Clip.antiAlias,
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              resolvedTop,
              horizontalPadding,
              bottomPadding + (viewInsetsBottom > 0 ? 8 : safeBottom),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (showHandle)
                  Center(
                    child: Container(
                      width: handleWidth,
                      height: 4,
                      margin: EdgeInsets.only(bottom: handleBottomGap),
                      decoration: BoxDecoration(
                        color: handleColor,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                builder(ctx),
              ],
            ),
          ),
        ),
      );
    },
  );
}

/// Delete/Remove confirmation drawer matching FigCraft `5831`, `6041`, and `6359`.
Future<bool> showElyraDeleteConfirmDrawer({
  required BuildContext context,
  required String title,
  required String itemName,
  required String description,
  String? itemSubtitle,
  Widget? previewLeading,
  String? badgeLabel,
  Color badgeBg = ElyraColors.amberSoft,
  Color badgeFg = ElyraColors.amberDeep,
  String confirmLabel = 'Yes, Delete',
}) async {
  final result = await showElyraDrawer<bool>(
    context: context,
    showHandle: true,
    topRadius: 40,
    horizontalPadding: 20,
    topPadding: 12,
    bottomPadding: 26,
    handleBottomGap: 16,
    builder: (ctx) => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 56,
          height: 56,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: ElyraColors.dangerSoft,
            shape: BoxShape.circle,
          ),
          child: const ElyraTrashIcon(
            color: Color(0xFFB91C1C),
            size: 18,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          title,
          style: ElyraText.h2(size: 20, color: ElyraColors.textPrimary),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          constraints: const BoxConstraints(minHeight: 70),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(
            color: ElyraColors.bg,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: ElyraColors.border),
          ),
          child: Row(
            children: [
              if (previewLeading != null) ...[
                previewLeading,
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: previewLeading == null
                      ? CrossAxisAlignment.center
                      : CrossAxisAlignment.start,
                  children: [
                    Text(
                      itemName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: ElyraText.h3(size: 14),
                    ),
                    if (itemSubtitle != null && itemSubtitle.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        itemSubtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: ElyraText.body(
                          size: 11.5,
                          color: ElyraColors.textBodyMuted,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (badgeLabel != null && badgeLabel.isNotEmpty) ...[
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: badgeBg,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Text(
                    badgeLabel,
                    style: ElyraText.body(
                      size: 11,
                      weight: FontWeight.w700,
                      color: badgeFg,
                      height: 1,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 14),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            description,
            style: ElyraText.body(
              size: 12.5,
              color: ElyraColors.textBodyMuted,
              height: 18 / 12.5,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 18),
        ElyraPrimaryButton(
          label: confirmLabel,
          bg: const Color(0xFFB91C1C),
          fg: Colors.white,
          height: 50,
          showShadow: false,
          onPressed: () => Navigator.of(ctx).pop(true),
        ),
        const SizedBox(height: 10),
        ElyraOutlineButton(
          label: 'Cancel',
          bg: ElyraColors.surfaceMuted,
          borderColor: ElyraColors.border,
          fg: ElyraColors.textPrimary,
          height: 48,
          onPressed: () => Navigator.of(ctx).pop(false),
        ),
      ],
    ),
  );
  return result ?? false;
}
