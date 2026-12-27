import 'package:flutter/material.dart';

enum ElyraPlan {
  standard,
  pro,
  lite,
}

extension ElyraPlanMeta on ElyraPlan {
  String get displayName => switch (this) {
        ElyraPlan.standard => 'Elyra Standard',
        ElyraPlan.pro => 'Elyra Pro',
        ElyraPlan.lite => 'Elyra Lite',
      };

  String get shortLabel => switch (this) {
        ElyraPlan.standard => 'Standard',
        ElyraPlan.pro => 'Pro',
        ElyraPlan.lite => 'Lite',
      };

  String get priceLabel => switch (this) {
        ElyraPlan.standard => 'Rp 25.000',
        ElyraPlan.pro => 'Rp 100.000',
        ElyraPlan.lite => 'Rp 0',
      };

  String get billingSubtitle => switch (this) {
        ElyraPlan.standard => 'Rp 25.000/mo · 14-day free trial',
        ElyraPlan.pro => 'Rp 100.000/mo · Full multi-outlet suite',
        ElyraPlan.lite => 'Free forever · No expiry',
      };

  String get description => switch (this) {
        ElyraPlan.standard =>
          'For growing cafes & small teams needing multi-outlet control, recipes, taxes & discounts.',
        ElyraPlan.pro =>
          'Full power for multi-branch operations with live photo Staff Attendance (Absensi) & Excel exports.',
        ElyraPlan.lite =>
          'Start selling right away for free — 1 outlet, essential POS register, and up to 2 staff accounts.',
      };

  String get mascotAsset => switch (this) {
        ElyraPlan.standard => 'assets/images/elyra_std.png',
        ElyraPlan.pro => 'assets/images/elyra_pro.png',
        ElyraPlan.lite => 'assets/images/elyra_lite.png',
      };

  int get maxOutlets => switch (this) {
        ElyraPlan.standard => 3,
        ElyraPlan.pro => 6,
        ElyraPlan.lite => 1,
      };

  int get maxStaff => switch (this) {
        ElyraPlan.standard => 12,
        ElyraPlan.pro => 24,
        ElyraPlan.lite => 2,
      };

  bool get supportsMultiOutlet => this != ElyraPlan.lite;
  bool get supportsTaxesDiscounts => this != ElyraPlan.lite;
  bool get supportsAttendance => this == ElyraPlan.pro;

  Color get accent => switch (this) {
        ElyraPlan.standard => const Color(0xFFFDB026),
        ElyraPlan.pro => const Color(0xFF7E4560),
        ElyraPlan.lite => const Color(0xFF1AB5A8),
      };

  Color get onAccent => switch (this) {
        ElyraPlan.standard => const Color(0xFF111111),
        ElyraPlan.pro => const Color(0xFFFFFFFF),
        ElyraPlan.lite => const Color(0xFF111111),
      };

  Color get accentOnDark => switch (this) {
        ElyraPlan.standard => const Color(0xFFFDB026),
        ElyraPlan.pro => const Color(0xFFC988A6),
        ElyraPlan.lite => const Color(0xFF4FD1C5),
      };

  Color get accentText => switch (this) {
        ElyraPlan.standard => const Color(0xFF9A3412),
        ElyraPlan.pro => const Color(0xFF7E4560),
        ElyraPlan.lite => const Color(0xFF0F766E),
      };

  Color get accentSoft => switch (this) {
        ElyraPlan.standard => const Color(0xFFFFF4DC),
        ElyraPlan.pro => const Color(0xFFF5EDF1),
        ElyraPlan.lite => const Color(0xFFE7F8F6),
      };

  Color get accentTint => switch (this) {
        ElyraPlan.standard => const Color(0xFFFFF9EB),
        ElyraPlan.pro => const Color(0xFFFAF4F7),
        ElyraPlan.lite => const Color(0xFFF0FDFA),
      };

  Color get ambientGlow => switch (this) {
        ElyraPlan.standard => const Color(0xFFFDB026),
        ElyraPlan.pro => const Color(0xFF9B5A78),
        ElyraPlan.lite => const Color(0xFF1AB5A8),
      };

  /// Active bottom-nav icon fill (`Home Roof Base` 359 / 1242 / 2994).
  Color get navActiveFill => switch (this) {
        ElyraPlan.standard => const Color(0xFFFDB026),
        ElyraPlan.pro => const Color(0xFFB87494),
        ElyraPlan.lite => const Color(0xFF4FD1C5),
      };

  /// Wordmark suffix colour (`Pro` 1842 / `Lite` 3002). Standard has none.
  Color get wordmarkSuffixColor => switch (this) {
        ElyraPlan.standard => const Color(0xFF111111),
        ElyraPlan.pro => const Color(0xFF80445E),
        ElyraPlan.lite => const Color(0xFF0F766E),
      };

  /// Home `Task Icon Tile` box (fill, stroke) — 323 / 1307 / 3060.
  (Color, Color) get taskBoxColors => switch (this) {
        ElyraPlan.standard => (const Color(0xFFFDB026), const Color(0xFF8C5200)),
        ElyraPlan.pro => (const Color(0xFF7E4560), const Color(0xFF592B42)),
        ElyraPlan.lite => (const Color(0xFF1AB5A8), const Color(0xFF0B5E58)),
      };

  /// Home `Highlight Card Primary` linear gradient stops (0, .55, 1).
  List<Color> get highlightGradient => switch (this) {
        ElyraPlan.standard => const [
            Color(0xFFFFD046),
            Color(0xFFFDB026),
            Color(0xFFFA9312),
          ],
        ElyraPlan.pro => const [
            Color(0xFF9B5A78),
            Color(0xFF7E4560),
            Color(0xFF5B2B42),
          ],
        ElyraPlan.lite => const [
            Color(0xFF0E7E75),
            Color(0xFF0C6F67),
            Color(0xFF0A544E),
          ],
      };

  /// (eyebrow/footnote, headline) text colours on the highlight card.
  (Color, Color) get highlightTextColors => switch (this) {
        ElyraPlan.standard => (const Color(0xFF3A240C), const Color(0xFF5C2446)),
        ElyraPlan.pro => (const Color(0xFFF3E6EC), const Color(0xFFFFFFFF)),
        ElyraPlan.lite => (const Color(0xFFE7F8F6), const Color(0xFFFFFFFF)),
      };

  /// Mini chart bar colours (bars 1..4) on the highlight card.
  List<Color> get highlightBars => switch (this) {
        ElyraPlan.standard => const [
            Color(0xFFFDE08B),
            Color(0xFFFDB026),
            Color(0xFF7E4560),
            Color(0xFF1AB5A8),
          ],
        ElyraPlan.pro => const [
            Color(0xFFE2C2D1),
            Color(0xFF7E4560),
            Color(0xFF7E4560),
            Color(0xFF1AB5A8),
          ],
        ElyraPlan.lite => const [
            Color(0xFFB2EFEA),
            Color(0xFF1AB5A8),
            Color(0xFF1AB5A8),
            Color(0xFF0F766E),
          ],
      };

  /// `Highlight Card Peek` gradient + title (text, colour).
  (List<Color>, String, Color) get highlightPeek => switch (this) {
        ElyraPlan.standard => (
            const [Color(0xFF3E2414), Color(0xFF1E1008)],
            'Pro',
            const Color(0xFFFDB026),
          ),
        ElyraPlan.pro => (
            const [Color(0xFF351E2A), Color(0xFF1C0F16)],
            'Pro',
            const Color(0xFFD69BB6),
          ),
        ElyraPlan.lite => (
            const [Color(0xFF183835), Color(0xFF0C1E1C)],
            'Lite',
            const Color(0xFF5EEAD4),
          ),
      };

  /// Exact linear `Top Warm Wash` stops from FigCraft `260` / `1245` / `2997`.
  List<Color> get topWarmWashColors => switch (this) {
        ElyraPlan.standard => const [
            Color(0x70FDE08B),
            Color(0x30FCE8BC),
            Color(0x00F9F9F9),
          ],
        ElyraPlan.pro => const [
            Color(0x62C89BB0),
            Color(0x2AE8CEBA),
            Color(0x00F9F9F9),
          ],
        ElyraPlan.lite => const [
            Color(0x619CE6DF),
            Color(0x29C9F2ED),
            Color(0x00F9F9F9),
          ],
      };

  /// Exact radial `Top Right Glow` stops from FigCraft `261` / `1246` / `2998`.
  List<Color> get topRightGlowColors => switch (this) {
        ElyraPlan.standard => const [
            Color(0xDDFD9707),
            Color(0x95FDAF27),
            Color(0x30FCD276),
            Color(0x00F9F9F9),
          ],
        ElyraPlan.pro => const [
            Color(0xCC7E4560),
            Color(0x829F5878),
            Color(0x28D8B4C4),
            Color(0x00F9F9F9),
          ],
        ElyraPlan.lite => const [
            Color(0xAD1AB5A8),
            Color(0x6B4FD1C5),
            Color(0x24B2EFEA),
            Color(0x00F9F9F9),
          ],
      };
}
