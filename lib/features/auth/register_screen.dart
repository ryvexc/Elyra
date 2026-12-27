import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/state/elyra_models.dart';
import '../../core/state/elyra_scope.dart';
import '../../core/theme/elyra_plan.dart';
import '../../core/theme/elyra_tokens.dart';
import '../../shared/widgets/elyra_ambient_header.dart';
import '../../shared/widgets/elyra_brand_mark.dart';
import '../../shared/widgets/elyra_buttons.dart';
import '../../shared/widgets/elyra_cards.dart';
import '../../shared/widgets/elyra_responsive.dart';
import 'preference_sheet.dart';

/// Matches FigCraft Frames `Register Screen` (149),
/// `Register Screen - Continue Clicked` (1924),
/// and `Register Screen - Finish Setup Clicked` (1964).
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  int _step = 0;
  bool _agree = true;
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _storeCtrl = TextEditingController(text: 'Kopi Elyra · Senopati');
  final _addressCtrl = TextEditingController();
  String _category = 'Cafe';
  String _taxPreset = 'IDR (Rp) · PPN 11%';
  String _ownerPin = '1234';

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _storeCtrl.dispose();
    _addressCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final isWide = ElyraBreakpoints.isWide(context);

    final titles = [
      (
        'Create your account',
        'Set up your owner profile to launch your first outlet.',
      ),
      (
        'Set up your store',
        'Tell us about your main outlet so receipts and reports are ready.',
      ),
      (
        'Create your Owner PIN',
        'Protect voids, refunds, and daily cash drawer closures with a 6-digit PIN.',
      ),
    ];

    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Step bar (y=56, h=40)
        SizedBox(
          height: 40,
          child: Row(
            children: [
              ElyraCircleBackButton(
                onTap: () {
                  if (_step > 0) {
                    setState(() => _step -= 1);
                  } else {
                    Navigator.of(context).pop();
                  }
                },
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(3, (i) {
                    final active = i <= _step;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      height: 6,
                      width: i == _step ? 38 : 16,
                      decoration: BoxDecoration(
                        color: active ? plan.accent : const Color(0xFFDEDEE4),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    );
                  }),
                ),
              ),
              Container(
                width: 46,
                height: 28,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFFEFEFF2),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  '${_step + 1} / 3',
                  style: ElyraText.body(
                    size: 12,
                    weight: FontWeight.w600,
                    color: ElyraColors.textBodyMuted,
                    height: 1,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text(
          titles[_step].$1,
          style: ElyraText.h1(size: 26, letterSpacing: -0.26),
        ),
        const SizedBox(height: 4),
        Text(
          titles[_step].$2,
          style: ElyraText.body(
            size: 14,
            color: ElyraColors.textBodyMuted,
            height: 20 / 14,
          ),
        ),
        if (_step == 0) ...[
          const SizedBox(height: 24),
          Container(
            height: 68,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: ElyraColors.dark,
              borderRadius: BorderRadius.circular(20),
              boxShadow: ElyraShadows.hero,
            ),
            child: Row(
              children: [
                ElyraBrandMark(
                  size: 40,
                  radius: 14,
                  background: plan.accent,
                  letterColor: plan.onAccent,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        plan.displayName,
                        style: ElyraText.body(
                          size: 14.5,
                          weight: FontWeight.w700,
                          color: Colors.white,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        plan.billingSubtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: ElyraText.body(
                          size: 12,
                          color: const Color(0xFFB0B3B8),
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
                Material(
                  color: Colors.white.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(15),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(15),
                    onTap: () => showPreferenceDrawer(context),
                    child: SizedBox(
                      width: 68,
                      height: 30,
                      child: Center(
                        child: Text(
                          'Change',
                          style: ElyraText.body(
                            size: 12,
                            weight: FontWeight.w600,
                            color: plan.accentOnDark,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        SizedBox(height: _step == 0 ? 16 : 20),
        if (_step == 0)
          _buildStepOne()
        else if (_step == 1)
          _buildStepTwo()
        else
          _buildStepThree(plan),
        if (_step == 0) ...[
          const SizedBox(height: 18),
          InkWell(
            onTap: () => setState(() => _agree = !_agree),
            child: Row(
              children: [
                Container(
                  width: 20,
                  height: 20,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: _agree ? plan.accent : ElyraColors.surface,
                    borderRadius: BorderRadius.circular(6),
                    border: _agree
                        ? null
                        : Border.all(color: ElyraColors.border),
                  ),
                  child: _agree
                      ? Icon(
                          Icons.check_rounded,
                          size: 14,
                          color: plan.onAccent,
                        )
                      : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      style: ElyraText.body(
                        size: 12.5,
                        color: const Color(0xFF444444),
                        height: 18 / 12.5,
                      ),
                      children: const [
                        TextSpan(text: "I agree to Elyra's "),
                        TextSpan(
                          text: 'Terms of Service',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: ElyraColors.textPrimary,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                        TextSpan(text: ' and '),
                        TextSpan(
                          text: 'Privacy Policy.',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: ElyraColors.textPrimary,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        SizedBox(height: _step == 0 ? 28 : (_step == 1 ? 64 : 150)),
        _step == 2
            ? ElyraPrimaryButton.dark(
                label: 'Launch My Store',
                trailingIcon: Icons.arrow_forward_rounded,
                arrowColor: plan.accentOnDark,
                height: 56,
                fontSize: 15.5,
                onPressed: _launch,
              )
            : ElyraPrimaryButton.plan(
                plan: plan,
                label: _step == 0
                    ? 'Continue to Store Setup'
                    : 'Next: Set Owner PIN',
                trailingIcon: Icons.arrow_forward_rounded,
                height: 56,
                fontSize: 15.5,
                onPressed: (_step == 0 && !_agree)
                    ? null
                    : () => setState(() => _step += 1),
              ),
        const SizedBox(height: 18),
        Center(
          child: _step == 0
              ? InkWell(
                  onTap: () => Navigator.of(context).pop(),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    child: RichText(
                      text: TextSpan(
                        style: ElyraText.body(
                          size: 13,
                          color: ElyraColors.textBodyMuted,
                        ),
                        children: [
                          const TextSpan(text: 'Already have an account? '),
                          TextSpan(
                            text: 'Sign in',
                            style: ElyraText.body(
                              size: 13,
                              weight: FontWeight.w700,
                              color: ElyraColors.textPrimary,
                            ).copyWith(
                              decoration: TextDecoration.underline,
                              decorationColor: ElyraColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              : _step == 1
                  ? InkWell(
                      onTap: () => setState(() => _step = 2),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        child: Text(
                          'Skip for now',
                          style: ElyraText.body(
                            size: 13,
                            weight: FontWeight.w600,
                            color: ElyraColors.textBodyMuted,
                          ).copyWith(
                            decoration: TextDecoration.underline,
                            decorationColor: ElyraColors.textBodyMuted,
                          ),
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
        ),
      ],
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: ElyraColors.bg,
        body: ElyraAmbientBackdrop(
          plan: plan,
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  isWide ? 24 : 20,
                  8,
                  isWide ? 24 : 20,
                  20,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 460),
                  child: body,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _launch() {
    final store = context.elyra;
    if (_nameCtrl.text.trim().isNotEmpty) {
      store.ownerName = _nameCtrl.text.trim();
    }
    if (_emailCtrl.text.trim().isNotEmpty) {
      store.ownerEmail = _emailCtrl.text.trim();
    }
    Navigator.of(context).popUntil((r) => r.isFirst);
    store.setMode(AppMode.owner);
  }

  InputDecoration _regInputDecoration({
    String? hint,
    Widget? prefixIcon,
  }) =>
      InputDecoration(
        filled: true,
        fillColor: ElyraColors.surfaceMuted,
        prefixIcon: prefixIcon,
        hintText: hint,
        hintStyle: ElyraText.body(size: 14, color: ElyraColors.textMuted),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: ElyraColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: ElyraColors.border),
        ),
      );

  Widget _buildStepOne() {
    return ElyraCard(
      padding: const EdgeInsets.all(18),
      radius: 24,
      shadows: const [
        BoxShadow(
          color: Color(0x12000000),
          offset: Offset(0, 6),
          blurRadius: 20,
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Full Name',
            style: ElyraText.body(
              size: 12,
              weight: FontWeight.w600,
              color: ElyraColors.textLabel,
            ),
          ),
          const SizedBox(height: 5),
          SizedBox(
            height: 48,
            child: TextField(
              controller: _nameCtrl,
              style: ElyraText.body(size: 14),
              decoration: _regInputDecoration(
                hint: 'e.g. Ryve Pratama',
                prefixIcon: const Icon(
                  Icons.account_circle_outlined,
                  size: 20,
                  color: ElyraColors.textMuted,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'Business Email',
            style: ElyraText.body(
              size: 12,
              weight: FontWeight.w600,
              color: ElyraColors.textLabel,
            ),
          ),
          const SizedBox(height: 5),
          SizedBox(
            height: 48,
            child: TextField(
              controller: _emailCtrl,
              keyboardType: TextInputType.emailAddress,
              style: ElyraText.body(size: 14),
              decoration: _regInputDecoration(
                hint: 'owner@yourstore.com',
                prefixIcon: const Icon(
                  Icons.mail_outline_rounded,
                  size: 20,
                  color: ElyraColors.textMuted,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'WhatsApp / Phone Number',
            style: ElyraText.body(
              size: 12,
              weight: FontWeight.w600,
              color: ElyraColors.textLabel,
            ),
          ),
          const SizedBox(height: 5),
          Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: ElyraColors.surfaceMuted,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: ElyraColors.border),
            ),
            child: Row(
              children: [
                // Indonesian flag circle (20x20, red top / white bottom)
                Container(
                  width: 20,
                  height: 20,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFFDEDEE4),
                      width: 0.6,
                    ),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(child: ColoredBox(color: Color(0xFFDC2626))),
                      Expanded(child: ColoredBox(color: Colors.white)),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  '+62',
                  style: ElyraText.body(
                    size: 14,
                    weight: FontWeight.w600,
                    color: ElyraColors.textPrimary,
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  width: 1,
                  height: 20,
                  color: const Color(0xFFDCDCE2),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _phoneCtrl,
                    keyboardType: TextInputType.phone,
                    style: ElyraText.body(size: 14),
                    decoration: InputDecoration(
                      isDense: true,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      filled: false,
                      contentPadding: EdgeInsets.zero,
                      hintText: '812 3456 7890',
                      hintStyle: ElyraText.body(
                        size: 14,
                        color: ElyraColors.textMuted,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Text(
                'Referral / Promo Code',
                style: ElyraText.body(
                  size: 12,
                  weight: FontWeight.w600,
                  color: ElyraColors.textLabel,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFEFF2),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Text(
                  'Optional',
                  style: ElyraText.body(
                    size: 10,
                    weight: FontWeight.w500,
                    color: ElyraColors.textBodyMuted,
                    height: 1.1,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          SizedBox(
            height: 48,
            child: TextField(
              style: ElyraText.body(size: 14),
              decoration: _regInputDecoration(
                hint: 'Enter promo code',
                prefixIcon: const Icon(
                  Icons.local_offer_outlined,
                  size: 19,
                  color: ElyraColors.textMuted,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepTwo() {
    const categories = ['Cafe', 'F&B', 'Retail', 'Salon'];
    const presets = [
      'IDR (Rp) · PPN 11%',
      'IDR (Rp) · Service 5%',
      'IDR (Rp) · Tax Included',
    ];
    return ElyraCard(
      padding: const EdgeInsets.fromLTRB(18, 20, 18, 20),
      radius: 24,
      shadows: const [
        BoxShadow(
          color: Color(0x12000000),
          offset: Offset(0, 6),
          blurRadius: 20,
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Store / Outlet Name',
            style: ElyraText.body(
              size: 12,
              weight: FontWeight.w600,
              color: ElyraColors.textLabel,
            ),
          ),
          const SizedBox(height: 5),
          SizedBox(
            height: 48,
            child: TextField(
              controller: _storeCtrl,
              style: ElyraText.body(size: 14, weight: FontWeight.w500),
              decoration: _regInputDecoration(),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Business Category',
            style: ElyraText.body(
              size: 12,
              weight: FontWeight.w600,
              color: ElyraColors.textLabel,
            ),
          ),
          const SizedBox(height: 7),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final c in categories)
                InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () => setState(() => _category = c),
                  child: Container(
                    height: 36,
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    decoration: BoxDecoration(
                      color: _category == c
                          ? ElyraColors.dark
                          : ElyraColors.surfaceMuted,
                      borderRadius: BorderRadius.circular(18),
                      border: _category == c
                          ? null
                          : Border.all(color: ElyraColors.border),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          c,
                          style: ElyraText.body(
                            size: 12.5,
                            weight: _category == c
                                ? FontWeight.w600
                                : FontWeight.w500,
                            color: _category == c
                                ? Colors.white
                                : ElyraColors.textDarkSoft,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            'Outlet Address',
            style: ElyraText.body(
              size: 12,
              weight: FontWeight.w600,
              color: ElyraColors.textLabel,
            ),
          ),
          const SizedBox(height: 5),
          SizedBox(
            height: 72,
            child: TextField(
              controller: _addressCtrl,
              maxLines: 2,
              style: ElyraText.body(size: 14),
              decoration: _regInputDecoration(
                hint: 'Jl. Senopati No. 42, Jakarta Selatan',
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Currency & Tax Preset',
            style: ElyraText.body(
              size: 12,
              weight: FontWeight.w600,
              color: ElyraColors.textLabel,
            ),
          ),
          const SizedBox(height: 5),
          SizedBox(
            height: 48,
            child: DropdownButtonFormField<String>(
              initialValue: _taxPreset,
              icon: const Icon(
                Icons.keyboard_arrow_down_rounded,
                color: ElyraColors.textSecondary,
              ),
              style: ElyraText.body(size: 14, weight: FontWeight.w500),
              decoration: _regInputDecoration(),
              items: [
                for (final p in presets)
                  DropdownMenuItem(value: p, child: Text(p)),
              ],
              onChanged: (v) {
                if (v != null) setState(() => _taxPreset = v);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepThree(ElyraPlan plan) {
    return ElyraCard(
      padding: const EdgeInsets.fromLTRB(16, 26, 16, 24),
      radius: 24,
      shadows: const [
        BoxShadow(
          color: Color(0x12000000),
          offset: Offset(0, 6),
          blurRadius: 20,
        ),
      ],
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(6, (i) {
              final filled = i < _ownerPin.length;
              final focused = i == _ownerPin.length;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    if (_ownerPin.length >= 6) {
                      _ownerPin = '1234';
                    } else {
                      _ownerPin += '${i + 1}';
                    }
                  });
                },
                child: Container(
                  width: 46,
                  height: 56,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: focused
                        ? plan.accentTint
                        : filled
                            ? ElyraColors.surface
                            : ElyraColors.surfaceMuted,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: focused
                          ? plan.accent
                          : filled
                              ? ElyraColors.textPrimary
                              : ElyraColors.border,
                      width: focused ? 2.0 : (filled ? 1.5 : 1.0),
                    ),
                  ),
                  child: filled
                      ? Container(
                          width: 14,
                          height: 14,
                          decoration: const BoxDecoration(
                            color: ElyraColors.textPrimary,
                            shape: BoxShape.circle,
                          ),
                        )
                      : null,
                ),
              );
            }),
          ),
          const SizedBox(height: 24),
          Container(
            width: double.infinity,
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.centerLeft,
            decoration: BoxDecoration(
              color: ElyraColors.tealSoft,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const ElyraDotText(
              text: 'PIN is encrypted locally & never shared with staff.',
              dotColor: ElyraColors.teal,
              textColor: ElyraColors.tealText,
              fontSize: 11.2,
              weight: FontWeight.w500,
              dotSize: 8,
            ),
          ),
        ],
      ),
    );
  }
}
