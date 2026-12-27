import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/state/elyra_models.dart';
import '../../core/state/elyra_scope.dart';
import '../../core/theme/elyra_plan.dart';
import '../../core/theme/elyra_tokens.dart';
import '../../shared/widgets/elyra_brand_mark.dart';
import '../../shared/widgets/elyra_buttons.dart';
import '../../shared/widgets/elyra_cards.dart';
import '../../shared/widgets/elyra_figcraft_vectors.dart';
import '../../shared/widgets/elyra_icons.dart';
import '../../shared/widgets/elyra_responsive.dart';
import 'create_account_drawer.dart';
import 'forgot_password_screen.dart';
import 'preference_sheet.dart';
import 'staff_pin_screen.dart';

/// Matches FigCraft `Login Screen` (7) on Mobile and Wide Screen (32463 / 32379).
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscure = true;
  bool _remember = true;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final isWide = ElyraBreakpoints.isWide(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: ElyraColors.darkDeep,
        body: isWide
            ? _buildWideLayout(context, plan, store.language)
            : _buildMobileLayout(context, plan, store.language),
      ),
    );
  }

  Widget _buildWideLayout(
    BuildContext context,
    ElyraPlan plan,
    String lang,
  ) {
    return Stack(
      children: [
        _DarkAmbientGlows(plan: plan),
        SafeArea(
          child: Row(
            children: [
              Expanded(
                flex: 11,
                child: Padding(
                  padding: const EdgeInsets.all(48),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          ElyraBrandMark(
                            size: 40,
                            radius: 12,
                            background: ElyraColors.darkTile,
                            letterColor: plan.accentOnDark,
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.1),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'Elyra',
                            style: ElyraText.h2(
                              size: 22,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 8),
                          ElyraPill(
                            label: 'POS',
                            bg: plan.accentOnDark.withValues(alpha: 0.14),
                            fg: plan.accentOnDark,
                            fontSize: 10,
                          ),
                          const Spacer(),
                          _PrefButton(
                            label: lang,
                            onTap: () => showPreferenceDrawer(context),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Text(
                        'Run every counter',
                        style: ElyraText.h1(
                          size: 48,
                          color: Colors.white,
                          letterSpacing: -0.6,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'from one screen.',
                        style: ElyraText.h1(
                          size: 48,
                          color: plan.accentOnDark,
                          letterSpacing: -0.6,
                        ),
                      ),
                      const SizedBox(height: 18),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 460),
                        child: Text(
                          'Manage multi-outlet orders, recipe stock, staff shifts, and live reports from a single calm workspace.',
                          style: ElyraText.body(
                            size: 16,
                            color: Colors.white.withValues(alpha: 0.72),
                            height: 1.5,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        'Elyra Point of Sales · Wide Screen Workspace',
                        style: ElyraText.body(
                          size: 12,
                          color: Colors.white.withValues(alpha: 0.45),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 9,
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(36),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 460),
                      child: Container(
                        padding: const EdgeInsets.all(36),
                        decoration: BoxDecoration(
                          color: ElyraColors.surface,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: ElyraShadows.sheetTop,
                        ),
                        child: _buildForm(context, plan),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMobileLayout(
    BuildContext context,
    ElyraPlan plan,
    String lang,
  ) {
    final topBase = elyraDesignTop(context);
    final screenH = MediaQuery.sizeOf(context).height;
    final sheetH = (screenH * (558.0 / 874.0)).clamp(480.0, screenH - 250.0);
    return Stack(
      children: [
        _DarkAmbientGlows(plan: plan),
        // Dark hero matching FigCraft `Login Screen` (7): top bar y=58, headline y=176
        Positioned(
          top: topBase + 8, // 58
          left: 24,
          right: 24,
          child: Row(
            children: [
              ElyraBrandMark(
                size: 36,
                radius: 12,
                background: ElyraColors.darkTile,
                letterColor: plan.accentOnDark,
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.1),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'Elyra',
                style: ElyraText.h2(size: 20, color: Colors.white),
              ),
              const SizedBox(width: 6),
              ElyraPill(
                label: 'POS',
                bg: plan.accentOnDark.withValues(alpha: 0.14),
                fg: plan.accentOnDark,
                fontSize: 10,
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ),
              ),
              const Spacer(),
              _PrefButton(
                label: lang,
                onTap: () => showPreferenceDrawer(context),
              ),
            ],
          ),
        ),
        Positioned(
          top: topBase + 126, // 176
          left: 24,
          right: 24,
          child: RichText(
            text: TextSpan(
              style: ElyraText.h1(
                size: 27,
                color: Colors.white,
                height: 32 / 27,
                letterSpacing: -0.27,
              ),
              children: [
                const TextSpan(text: 'Run every counter\nfrom '),
                TextSpan(
                  text: 'one pocket.',
                  style: TextStyle(color: plan.accentOnDark),
                ),
              ],
            ),
          ),
        ),
        // Auth White Sheet starting at y=316/874 (h=558/874)
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            height: sheetH,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: ElyraColors.surface,
              borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              boxShadow: ElyraShadows.sheetTop,
            ),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
              child: _buildForm(context, plan),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildForm(BuildContext context, ElyraPlan plan) {
    final store = context.elyra;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Sign in to your store',
          style: ElyraText.h2(size: 22),
        ),
        const SizedBox(height: 4),
        Text(
          'Access your register, catalog, and live reports.',
          style: ElyraText.body(
            size: 13.5,
            color: ElyraColors.textBodyMuted,
          ),
        ),
        const SizedBox(height: 22),
        Text(
          'Email or phone number',
          style: ElyraText.h3(
            size: 12.5,
            weight: FontWeight.w600,
            color: ElyraColors.textLabel,
          ),
        ),
        const SizedBox(height: 6),
        SizedBox(
          height: 52,
          child: TextField(
            controller: _emailCtrl,
            keyboardType: TextInputType.emailAddress,
            style: ElyraText.body(size: 14.5),
            decoration: InputDecoration(
              filled: true,
              fillColor: ElyraColors.surfaceMuted,
              prefixIcon: const Padding(
                padding: EdgeInsets.only(left: 17, right: 12),
                child: ElyraMailIcon(),
              ),
              prefixIconConstraints:
                  const BoxConstraints(minWidth: 49, minHeight: 20),
              hintText: 'owner@yourstore.com',
              hintStyle: ElyraText.body(
                size: 14.5,
                color: ElyraColors.textMuted,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: ElyraColors.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: ElyraColors.border),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          'Password',
          style: ElyraText.h3(
            size: 12.5,
            weight: FontWeight.w600,
            color: ElyraColors.textLabel,
          ),
        ),
        const SizedBox(height: 6),
        SizedBox(
          height: 52,
          child: TextField(
            controller: _passCtrl,
            obscureText: _obscure,
            style: ElyraText.body(size: 14.5),
            decoration: InputDecoration(
              filled: true,
              fillColor: ElyraColors.surfaceMuted,
              prefixIcon: const Padding(
                padding: EdgeInsets.only(left: 17, right: 12),
                child: ElyraLockIcon(),
              ),
              prefixIconConstraints:
                  const BoxConstraints(minWidth: 49, minHeight: 20),
              hintText: 'Enter your password',
              hintStyle: ElyraText.body(
                size: 14.5,
                color: ElyraColors.textMuted,
              ),
              suffixIcon: IconButton(
                onPressed: () => setState(() => _obscure = !_obscure),
                icon: ElyraEyeIcon(slashed: _obscure),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: ElyraColors.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: ElyraColors.border),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            InkWell(
              onTap: () => setState(() => _remember = !_remember),
              borderRadius: BorderRadius.circular(6),
              child: Container(
                width: 18,
                height: 18,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: _remember ? ElyraColors.dark : Colors.white,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: _remember ? ElyraColors.dark : ElyraColors.border,
                  ),
                ),
                child: _remember
                    ? const ElyraCheckTick(
                        color: Colors.white,
                        width: 8.2,
                      )
                    : null,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Remember device',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: ElyraText.body(
                  size: 12.5,
                  weight: FontWeight.w500,
                  color: const Color(0xFF444444),
                ),
              ),
            ),
            const SizedBox(width: 8),
            TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const ForgotPasswordScreen(),
                ),
              ),
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                'Forgot password?',
                style: ElyraText.body(
                  size: 12.5,
                  weight: FontWeight.w600,
                  color: plan.accentText,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        ElyraPrimaryButton.dark(
          label: 'Sign In',
          trailingIcon: Icons.arrow_forward_rounded,
          arrowColor: plan.accentOnDark,
          height: 54,
          onPressed: () => store.setMode(AppMode.owner),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            const Expanded(child: Divider(color: ElyraColors.borderSoft)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                'or continue with',
                style: ElyraText.body(
                  size: 11.5,
                  color: ElyraColors.textMuted,
                ),
              ),
            ),
            const Expanded(child: Divider(color: ElyraColors.borderSoft)),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: ElyraOutlineButton(
                label: 'Staff PIN',
                leading: const ElyraKeypadDotIcon(),
                bg: ElyraColors.surfaceMuted,
                borderColor: ElyraColors.border,
                height: 48,
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const StaffPinScreen()),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElyraOutlineButton(
                label: 'Google',
                leading: const ElyraGoogleMark(),
                bg: ElyraColors.surfaceMuted,
                borderColor: ElyraColors.border,
                height: 48,
                onPressed: () => store.setMode(AppMode.owner),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Center(
          child: InkWell(
            onTap: () => showCreateAccountDrawer(context),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: RichText(
                text: TextSpan(
                  style: ElyraText.body(
                    size: 13.5,
                    color: ElyraColors.textBodyMuted,
                  ),
                  children: [
                    const TextSpan(text: 'New to Elyra? '),
                    TextSpan(
                      text: 'Create account',
                      style: ElyraText.body(
                        size: 13.5,
                        weight: FontWeight.w700,
                        color: plan.accentText,
                      ).copyWith(
                        decoration: TextDecoration.underline,
                        decorationColor: plan.accentText,
                        decorationThickness: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Center(
          child: Text(
            'v0.1.0 · Elyra Point of Sales',
            style: ElyraText.body(size: 11, color: ElyraColors.textMuted),
          ),
        ),
      ],
    );
  }
}

class _PrefButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _PrefButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: ElyraColors.darkTile,
      shape: StadiumBorder(
        side: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const ElyraGlobeIcon(),
              const SizedBox(width: 6),
              Text(
                label,
                style: ElyraText.body(
                  size: 12,
                  weight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 6),
              const ElyraVector(
                ref: 12,
                width: 7,
                height: 4,
                strokeColor: Color(0xFFD1D5DB),
                strokeWidth: 1.4,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DarkAmbientGlows extends StatelessWidget {
  final ElyraPlan plan;

  const _DarkAmbientGlows({required this.plan});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(child: ColoredBox(color: ElyraColors.darkDeep)),
        Positioned(
          top: -40,
          left: -70,
          child: IgnorePointer(
            child: Container(
              width: 280,
              height: 260,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    plan.accentOnDark.withValues(alpha: 0.30),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),
        Positioned(
          top: -60,
          right: -70,
          child: IgnorePointer(
            child: Container(
              width: 280,
              height: 260,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    ElyraColors.plum.withValues(alpha: 0.24),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),
        Positioned(
          top: 128,
          right: -40,
          child: IgnorePointer(
            child: Container(
              width: 220,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    ElyraColors.teal.withValues(alpha: 0.22),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
