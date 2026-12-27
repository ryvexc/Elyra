import 'package:flutter/material.dart';
import '../../../core/state/elyra_scope.dart';
import '../../../core/theme/elyra_plan.dart';
import '../../../core/theme/elyra_tokens.dart';
import '../../../shared/widgets/elyra_ambient_header.dart';
import '../../../shared/widgets/elyra_buttons.dart';
import '../../../shared/widgets/elyra_cards.dart';
import '../../../shared/widgets/elyra_responsive.dart';

class HelpBackupScreen extends StatelessWidget {
  const HelpBackupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    return ElyraSubPageScaffold(
      plan: store.plan,
      title: 'Help & Backup',
      body: ElyraContentMaxWidth(
        maxWidth: 740,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 28),
          children: [
            ElyraCard(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      'Auto Cloud Backup',
                      style: ElyraText.h3(size: 14.5),
                    ),
                    subtitle: Text(
                      'Last synced 2 minutes ago · Encrypted',
                      style: ElyraText.body(
                        size: 12,
                        color: ElyraColors.textMuted,
                      ),
                    ),
                    value: store.autoCloudBackup,
                    activeTrackColor: store.plan.accent,
                    onChanged: store.toggleCloudBackup,
                  ),
                  const SizedBox(height: 10),
                  ElyraPrimaryButton.plan(
                    plan: store.plan,
                    label: 'Backup Now',
                    icon: Icons.cloud_upload_outlined,
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('All store data backed up to cloud.'),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            ElyraCard(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('POS Support Center', style: ElyraText.h3(size: 15)),
                  const SizedBox(height: 6),
                  Text(
                    'Need help connecting your thermal printer or setting up QRIS? Reach our support team anytime.',
                    style: ElyraText.body(color: ElyraColors.textMuted),
                  ),
                  const SizedBox(height: 14),
                  ElyraOutlineButton(
                    label: 'Chat Support (WhatsApp)',
                    icon: Icons.support_agent_rounded,
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Support ticket opened (demo).'),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
