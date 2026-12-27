import 'package:flutter/material.dart';
import '../../../core/state/elyra_scope.dart';
import '../../../core/theme/elyra_tokens.dart';
import '../../../shared/widgets/elyra_ambient_header.dart';
import '../../../shared/widgets/elyra_buttons.dart';
import '../../../shared/widgets/elyra_cards.dart';
import '../../../shared/widgets/elyra_responsive.dart';

class PrintersDevicesScreen extends StatelessWidget {
  const PrintersDevicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    return ElyraSubPageScaffold(
      plan: store.plan,
      title: 'Printers & Devices',
      body: ElyraContentMaxWidth(
        maxWidth: 780,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 28),
          children: [
            for (final d in store.devices) ...[
              ElyraCard(
                onTap: () => store.toggleDevice(d.id),
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    ElyraIconBadge(
                      icon: d.type.contains('Scanner')
                          ? Icons.qr_code_scanner_rounded
                          : d.type.contains('Drawer')
                              ? Icons.point_of_sale_rounded
                              : Icons.print_rounded,
                      bg: d.connected
                          ? ElyraColors.tealSoft
                          : ElyraColors.inputBg,
                      fg: d.connected
                          ? ElyraColors.tealText
                          : ElyraColors.textMuted,
                      size: 46,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(d.name, style: ElyraText.h3(size: 14)),
                          Text(
                            '${d.type} · ${d.connection}',
                            style: ElyraText.body(
                              size: 12,
                              color: ElyraColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ElyraPill(
                      label: d.connected ? 'Online' : 'Offline',
                      bg: d.connected
                          ? ElyraColors.tealSoft
                          : ElyraColors.dangerSoft,
                      fg: d.connected
                          ? ElyraColors.tealText
                          : ElyraColors.danger,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
            ],
            const SizedBox(height: 10),
            ElyraPrimaryButton.dark(
              label: 'Test Print Receipt',
              icon: Icons.print_outlined,
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Test receipt sent to Epson TM-T82X.'),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
