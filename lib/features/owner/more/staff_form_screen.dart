import 'package:flutter/material.dart';
import '../../../core/state/elyra_models.dart';
import '../../../core/state/elyra_scope.dart';
import '../../../core/theme/elyra_plan.dart';
import '../../../core/theme/elyra_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/elyra_ambient_header.dart';
import '../../../shared/widgets/elyra_buttons.dart';
import '../../../shared/widgets/elyra_cards.dart';
import '../../../shared/widgets/elyra_responsive.dart';
import '../../../shared/widgets/elyra_sheet.dart';

class StaffFormScreen extends StatefulWidget {
  final StaffMember? member;

  const StaffFormScreen({super.key, this.member});

  @override
  State<StaffFormScreen> createState() => _StaffFormScreenState();
}

class _StaffFormScreenState extends State<StaffFormScreen> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _pinCtrl;
  late String _role;
  late String _outletId;
  late bool _active;

  bool get _isEditing => widget.member != null;

  @override
  void initState() {
    super.initState();
    final m = widget.member;
    _nameCtrl = TextEditingController(text: m?.name ?? '');
    _pinCtrl = TextEditingController(text: m?.pin ?? '112233');
    _role = m?.role ?? 'Cashier';
    _outletId = m?.outletId ?? 'out-1';
    _active = m?.active ?? true;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _pinCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    const roles = ['Cashier', 'Barista', 'Store Manager'];

    return ElyraSubPageScaffold(
      plan: store.plan,
      title: _isEditing ? 'Edit Staff' : 'Add Staff',
      actions: [
        if (_isEditing)
          IconButton(
            onPressed: _removeStaff,
            icon: const Icon(
              Icons.delete_outline_rounded,
              color: ElyraColors.danger,
            ),
          ),
      ],
      body: ElyraContentMaxWidth(
        maxWidth: 720,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 28),
          children: [
            ElyraCard(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Full Name', style: ElyraText.h3(size: 12.5)),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _nameCtrl,
                    decoration: const InputDecoration(
                      hintText: 'e.g., Nadia Rahma',
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text('POS Login PIN (6 digits)', style: ElyraText.h3(size: 12.5)),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _pinCtrl,
                    keyboardType: TextInputType.number,
                    maxLength: 6,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.dialpad_rounded),
                      counterText: '',
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text('Role', style: ElyraText.h3(size: 12.5)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final r in roles)
                        ChoiceChip(
                          label: Text(r),
                          showCheckmark: false,
                          selected: _role == r,
                          selectedColor: ElyraColors.dark,
                          backgroundColor: ElyraColors.surfaceMuted,
                          shape: const StadiumBorder(),
                          side: BorderSide(
                            color: _role == r
                                ? ElyraColors.dark
                                : ElyraColors.border,
                          ),
                          labelStyle: ElyraText.body(
                            size: 12,
                            weight: FontWeight.w600,
                            color: _role == r
                                ? Colors.white
                                : ElyraColors.textDarkSoft,
                          ),
                          onSelected: (_) => setState(() => _role = r),
                        ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text('Assigned Outlet', style: ElyraText.h3(size: 12.5)),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    initialValue: _outletId,
                    items: [
                      for (final o in store.outlets)
                        DropdownMenuItem(value: o.id, child: Text(o.name)),
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => _outletId = v);
                    },
                  ),
                  const SizedBox(height: 12),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      'Active Account',
                      style: ElyraText.h3(size: 13.5),
                    ),
                    subtitle: Text(
                      'Allow this staff member to sign in with PIN',
                      style: ElyraText.body(
                        size: 11.5,
                        color: ElyraColors.textMuted,
                      ),
                    ),
                    value: _active,
                    activeTrackColor: store.plan.accent,
                    onChanged: (v) => setState(() => _active = v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            ElyraPrimaryButton.plan(
              plan: store.plan,
              label: _isEditing ? 'Save Staff Member' : 'Create Staff Account',
              onPressed: () {
                final name = _nameCtrl.text.trim();
                if (name.isEmpty) return;
                store.saveStaff(
                  StaffMember(
                    id: widget.member?.id ??
                        'stf-${DateTime.now().millisecondsSinceEpoch}',
                    name: name,
                    role: _role,
                    outletId: _outletId,
                    pin: _pinCtrl.text.trim().padRight(6, '0').substring(0, 6),
                    shiftLabel: widget.member?.shiftLabel ?? 'Shift #05',
                    active: _active,
                    clockInTime: widget.member?.clockInTime,
                    hasPhoto: widget.member?.hasPhoto ?? false,
                  ),
                  isNew: !_isEditing,
                );
                Navigator.of(context).pop();
              },
            ),
            if (_isEditing) ...[
              const SizedBox(height: 10),
              ElyraOutlineButton(
                label: 'Remove Staff Member',
                icon: Icons.delete_outline_rounded,
                fg: ElyraColors.danger,
                borderColor: ElyraColors.danger.withValues(alpha: 0.4),
                onPressed: _removeStaff,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _removeStaff() async {
    final m = widget.member!;
    final outletName = context.elyra.outlets
        .where((o) => o.id == m.outletId)
        .map((o) => o.name.split('·').first.trim())
        .firstOrNull;
    final ok = await showElyraDeleteConfirmDrawer(
      context: context,
      title: 'Remove this staff member?',
      itemName: m.name,
      itemSubtitle:
          outletName == null ? m.role : '${m.role} · $outletName',
      previewLeading: CircleAvatar(
        radius: 22,
        backgroundColor: ElyraColors.amberSoft,
        child: Text(
          initialsOf(m.name),
          style: ElyraText.h3(size: 14, color: ElyraColors.amberDeep),
        ),
      ),
      badgeLabel: m.active ? 'Active' : 'Inactive',
      badgeBg: m.active ? ElyraColors.tealSoft : ElyraColors.surfaceMuted,
      badgeFg: m.active ? ElyraColors.tealText : ElyraColors.textMuted,
      description:
          '${m.name} will lose register access immediately and their shift PIN (${m.pin}) will be revoked.',
      confirmLabel: 'Yes, Remove Staff',
    );
    if (ok && mounted) {
      context.elyra.deleteStaff(m.id);
      Navigator.of(context).pop();
    }
  }
}
