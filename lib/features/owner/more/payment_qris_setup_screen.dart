import 'package:flutter/material.dart';
import '../../../core/state/elyra_scope.dart';
import '../../../core/theme/elyra_tokens.dart';
import '../../../shared/widgets/elyra_ambient_header.dart';
import '../../../shared/widgets/elyra_buttons.dart';
import '../../../shared/widgets/elyra_cards.dart';
import '../../../shared/widgets/elyra_responsive.dart';

class PaymentQrisSetupScreen extends StatefulWidget {
  const PaymentQrisSetupScreen({super.key});

  @override
  State<PaymentQrisSetupScreen> createState() => _PaymentQrisSetupScreenState();
}

class _PaymentQrisSetupScreenState extends State<PaymentQrisSetupScreen> {
  final TextEditingController _merchantCtrl = TextEditingController();
  final TextEditingController _nmidCtrl = TextEditingController();
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      final store = context.elyra;
      _merchantCtrl.text = store.qrisMerchantName;
      _nmidCtrl.text = store.qrisNmid;
      _initialized = true;
    }
  }

  @override
  void dispose() {
    _merchantCtrl.dispose();
    _nmidCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    return ElyraSubPageScaffold(
      plan: store.plan,
      title: 'QRIS Setup',
      body: ElyraContentMaxWidth(
        maxWidth: 680,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 28),
          children: [
            ElyraCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const ElyraPill(
                    label: 'QRIS ACTIVE',
                    bg: ElyraColors.tealSoft,
                    fg: ElyraColors.tealText,
                  ),
                  const SizedBox(height: 14),
                  Image.asset(
                    'assets/images/qris_elyra_1043.png',
                    width: 180,
                    height: 180,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 8),
                  Text(_merchantCtrl.text, style: ElyraText.h3(size: 13)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            ElyraCard(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Merchant Display Name', style: ElyraText.h3(size: 12.5)),
                  const SizedBox(height: 6),
                  TextField(controller: _merchantCtrl),
                  const SizedBox(height: 14),
                  Text('NMID', style: ElyraText.h3(size: 12.5)),
                  const SizedBox(height: 6),
                  TextField(controller: _nmidCtrl),
                ],
              ),
            ),
            const SizedBox(height: 18),
            ElyraPrimaryButton.plan(
              plan: store.plan,
              label: 'Save QRIS Settings',
              onPressed: () {
                store.updateQrisSetup(
                  _merchantCtrl.text.trim(),
                  _nmidCtrl.text.trim(),
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('QRIS configuration saved.')),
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
