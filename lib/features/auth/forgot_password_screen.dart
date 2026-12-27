import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/state/elyra_scope.dart';
import '../../core/theme/elyra_plan.dart';
import '../../core/theme/elyra_tokens.dart';
import '../../shared/widgets/elyra_ambient_header.dart';
import '../../shared/widgets/elyra_buttons.dart';
import '../../shared/widgets/elyra_cards.dart';

/// Matches FigCraft Frame `Login Screen - Forgot Password Clicked` (1896).
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _ctrl = TextEditingController();
  bool _sent = false;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final plan = context.elyra.plan;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: ElyraColors.bg,
        body: ElyraAmbientBackdrop(
          plan: plan,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: ElyraCircleBackButton(
                      onTap: () => Navigator.of(context).maybePop(),
                    ),
                  ),
                  const SizedBox(height: 38),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      width: 64,
                      height: 64,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: ElyraColors.dark,
                        borderRadius: BorderRadius.circular(22),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x20000000),
                            offset: Offset(0, 8),
                            blurRadius: 20,
                          ),
                        ],
                      ),
                      child: Icon(
                        _sent
                            ? Icons.mark_email_read_outlined
                            : Icons.lock_rounded,
                        color: plan.accentOnDark,
                        size: 30,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    _sent ? 'Check your inbox' : 'Reset your password',
                    style: ElyraText.h1(
                      size: 26,
                      letterSpacing: -0.26,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    _sent
                        ? 'We sent a verification reset link to ${_ctrl.text.trim().isEmpty ? 'owner@yourstore.com' : _ctrl.text.trim()}. Open it within 15 minutes.'
                        : "Enter the email linked to your Elyra store account and we'll send a verification reset link.",
                    style: ElyraText.body(
                      size: 14,
                      color: ElyraColors.textBodyMuted,
                      height: 21 / 14,
                    ),
                  ),
                  const SizedBox(height: 30),
                  ElyraCard(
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
                          'Registered Business Email',
                          style: ElyraText.body(
                            size: 12.5,
                            weight: FontWeight.w600,
                            color: ElyraColors.textLabel,
                          ),
                        ),
                        const SizedBox(height: 8),
                        SizedBox(
                          height: 52,
                          child: TextField(
                            controller: _ctrl,
                            keyboardType: TextInputType.emailAddress,
                            style: ElyraText.body(size: 14.5),
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: ElyraColors.surfaceMuted,
                              prefixIcon: const Icon(
                                Icons.mail_outline_rounded,
                                size: 20,
                                color: ElyraColors.textMuted,
                              ),
                              hintText: 'owner@yourstore.com',
                              hintStyle: ElyraText.body(
                                size: 14.5,
                                color: ElyraColors.textMuted,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide:
                                    const BorderSide(color: ElyraColors.border),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16),
                                borderSide:
                                    const BorderSide(color: ElyraColors.border),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          width: double.infinity,
                          height: 38,
                          alignment: Alignment.centerLeft,
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          decoration: BoxDecoration(
                            color: plan.accentSoft,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Text(
                            'Reset links expire in 15 minutes for store security.',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: ElyraText.body(
                              size: 12,
                              color: ElyraColors.textBodyMuted,
                              height: 17 / 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  ElyraPrimaryButton.plan(
                    plan: plan,
                    label: _sent ? 'Back to Sign In' : 'Send Reset Link',
                    trailingIcon: Icons.arrow_forward_rounded,
                    height: 56,
                    fontSize: 15.5,
                    onPressed: () {
                      if (_sent) {
                        Navigator.of(context).maybePop();
                      } else {
                        setState(() => _sent = true);
                      }
                    },
                  ),
                  const Spacer(),
                  Center(
                    child: InkWell(
                      onTap: () => Navigator.of(context).maybePop(),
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
                              const TextSpan(text: 'Remember your password? '),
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
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
