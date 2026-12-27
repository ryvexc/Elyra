import 'package:flutter/material.dart';
import '../../../core/state/elyra_scope.dart';
import '../../../core/theme/elyra_tokens.dart';
import '../../../shared/widgets/elyra_ambient_header.dart';
import '../../../shared/widgets/elyra_buttons.dart';
import '../../../shared/widgets/elyra_cards.dart';
import '../../../shared/widgets/elyra_responsive.dart';

class PaymentCardSetupScreen extends StatefulWidget {
  const PaymentCardSetupScreen({super.key});

  @override
  State<PaymentCardSetupScreen> createState() => _PaymentCardSetupScreenState();
}

class _PaymentCardSetupScreenState extends State<PaymentCardSetupScreen> {
  final TextEditingController _termCtrl = TextEditingController();
  final TextEditingController _midCtrl = TextEditingController();
  String _bank = 'BCA';
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      final store = context.elyra;
      _bank = store.edcBank;
      _termCtrl.text = store.edcTerminalName;
      _midCtrl.text = store.edcMid;
      _initialized = true;
    }
  }

  @override
  void dispose() {
    _termCtrl.dispose();
    _midCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    const banks = ['BCA', 'Mandiri', 'BRI', 'BNI'];

    return ElyraSubPageScaffold(
      plan: store.plan,
      title: 'Bank Card / EDC Setup',
      body: ElyraContentMaxWidth(
        maxWidth: 680,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 28),
          children: [
            ElyraCard(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Acquirer Bank', style: ElyraText.h3(size: 12.5)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final b in banks)
                        ChoiceChip(
                          label: Text(b),
                          showCheckmark: false,
                          selected: _bank == b,
                          selectedColor: ElyraColors.plumSoft,
                          backgroundColor: ElyraColors.surfaceMuted,
                          shape: const StadiumBorder(),
                          side: BorderSide(
                            color: _bank == b
                                ? ElyraColors.plum
                                : ElyraColors.border,
                          ),
                          labelStyle: ElyraText.body(
                            size: 12,
                            weight: FontWeight.w600,
                            color: _bank == b
                                ? ElyraColors.plum
                                : ElyraColors.textDarkSoft,
                          ),
                          onSelected: (_) => setState(() => _bank = b),
                        ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text('Terminal Name', style: ElyraText.h3(size: 12.5)),
                  const SizedBox(height: 6),
                  TextField(controller: _termCtrl),
                  const SizedBox(height: 14),
                  Text('Merchant ID (MID)', style: ElyraText.h3(size: 12.5)),
                  const SizedBox(height: 6),
                  TextField(controller: _midCtrl),
                ],
              ),
            ),
            const SizedBox(height: 18),
            ElyraPrimaryButton.plan(
              plan: store.plan,
              label: 'Save EDC Settings',
              onPressed: () {
                store.updateCardSetup(
                  _bank,
                  _termCtrl.text.trim(),
                  _midCtrl.text.trim(),
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('EDC terminal settings saved.')),
                );
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
      ),
    );
  }
}
