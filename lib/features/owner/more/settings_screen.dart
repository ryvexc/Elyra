import 'package:flutter/material.dart';
import '../../../core/state/elyra_models.dart';
import '../../../core/state/elyra_scope.dart';
import '../../../core/theme/elyra_plan.dart';
import '../../../core/theme/elyra_tokens.dart';
import '../../../shared/widgets/elyra_ambient_header.dart';
import '../../../shared/widgets/elyra_buttons.dart';
import '../../../shared/widgets/elyra_cards.dart';
import '../../../shared/widgets/elyra_responsive.dart';
import '../../auth/preference_sheet.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    return ElyraSubPageScaffold(
      plan: store.plan,
      title: 'Settings',
      body: ElyraContentMaxWidth(
        maxWidth: 740,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 28),
          children: [
            ElyraCard(
              onTap: () => showPreferenceDrawer(context),
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  ElyraIconBadge(
                    icon: Icons.palette_outlined,
                    bg: store.plan.accentSoft,
                    fg: store.plan.accentText,
                    size: 44,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Workspace Plan & Language',
                            style: ElyraText.h3(size: 14.5)),
                        Text(
                          '${store.plan.displayName} · ${store.language}',
                          style: ElyraText.body(
                            size: 12,
                            color: ElyraColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded),
                ],
              ),
            ),
            const SizedBox(height: 12),
            ElyraCard(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  'Require Staff PIN to Void',
                  style: ElyraText.h3(size: 14.5),
                ),
                subtitle: Text(
                  'Extra security for cancellations & refunds',
                  style: ElyraText.body(
                    size: 12,
                    color: ElyraColors.textMuted,
                  ),
                ),
                value: store.requirePinToVoid,
                activeTrackColor: store.plan.accent,
                onChanged: store.toggleRequirePin,
              ),
            ),
            const SizedBox(height: 22),
            ElyraOutlineButton(
              label: 'Sign Out',
              icon: Icons.logout_rounded,
              fg: ElyraColors.danger,
              borderColor: ElyraColors.danger.withValues(alpha: 0.4),
              onPressed: () {
                Navigator.of(context).popUntil((r) => r.isFirst);
                store.setMode(AppMode.auth);
              },
            ),
          ],
        ),
      ),
    );
  }
}
