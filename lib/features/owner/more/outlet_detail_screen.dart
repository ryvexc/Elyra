import 'package:flutter/material.dart';
import '../../../core/state/elyra_models.dart';
import '../../../core/state/elyra_scope.dart';
import '../../../core/theme/elyra_plan.dart';
import '../../../core/theme/elyra_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/elyra_ambient_header.dart';
import '../../../shared/widgets/elyra_buttons.dart';
import '../../../shared/widgets/elyra_cards.dart';
import '../../../shared/widgets/elyra_icons.dart';
import '../../../shared/widgets/elyra_responsive.dart';
import '../../../shared/widgets/elyra_sheet.dart';

/// Matches FigCraft Frames `More - Outlet Detail Clicked` (`34034` / `34171` / `34313`)
/// and `More - Remove Outlet Clicked` (`34093` / `34233` / `34375`).
class OutletDetailScreen extends StatefulWidget {
  final Outlet outlet;
  final int counterNumber;

  const OutletDetailScreen({
    super.key,
    required this.outlet,
    this.counterNumber = 1,
  });

  @override
  State<OutletDetailScreen> createState() => _OutletDetailScreenState();
}

class _OutletDetailScreenState extends State<OutletDetailScreen> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _addressCtrl;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.outlet.name);
    _addressCtrl = TextEditingController(text: widget.outlet.address);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _addressCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final assignedStaff = store.staffList
        .where((s) => s.outletId == widget.outlet.id)
        .take(plan == ElyraPlan.lite ? 2 : 3)
        .toList();
    final emblemLetter = widget.counterNumber == 1
        ? 'E'
        : initialsOf(widget.outlet.name);
    final counterLabel = 'Counter 0${widget.counterNumber}';

    final editBadgeTextColor = switch (plan) {
      ElyraPlan.standard => const Color(0xFF9A6700),
      ElyraPlan.pro => ElyraColors.plum,
      ElyraPlan.lite => ElyraColors.tealText,
    };

    final staffRoleLabel = [
      (
        'AK',
        'Arif Kurniawan',
        'All outlets · Owner access',
        'Owner',
        ElyraColors.dark,
        Colors.white,
        plan.accentSoft,
        editBadgeTextColor,
      ),
      if (assignedStaff.isNotEmpty)
        (
          initialsOf(assignedStaff.first.name),
          assignedStaff.first.name,
          'PIN active · Shift Lead',
          'Manager',
          ElyraColors.amberSoft,
          const Color(0xFF9A6700),
          ElyraColors.plumSoft,
          ElyraColors.plum,
        ),
      if (plan != ElyraPlan.lite && assignedStaff.length > 1)
        (
          initialsOf(assignedStaff[1].name),
          assignedStaff[1].name,
          'PIN active · $counterLabel',
          'Cashier',
          ElyraColors.tealSoft,
          ElyraColors.tealText,
          ElyraColors.tealSoft,
          ElyraColors.tealText,
        ),
    ];

    return Scaffold(
      backgroundColor: ElyraColors.bg,
      body: ElyraAmbientBackdrop(
        plan: plan,
        child: Column(
          children: [
            // OD Top Bar (y=54, h=40)
            Padding(
              padding: EdgeInsets.fromLTRB(
                16,
                elyraDesignTop(context) + 4,
                16,
                16,
              ),
              child: SizedBox(
                height: 40,
                child: Row(
                  children: [
                    ElyraCircleBackButton(
                      onTap: () => Navigator.of(context).maybePop(),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Outlet Detail',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: ElyraText.h2(size: 20),
                      ),
                    ),
                    Container(
                      height: 26,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: ElyraColors.tealSoft,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: Text(
                        'Open · $counterLabel',
                        style: ElyraText.body(
                          size: 11,
                          weight: FontWeight.w700,
                          color: ElyraColors.tealText,
                          height: 1,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: ElyraContentMaxWidth(
                maxWidth: 820,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 36),
                  children: [
                    // OD Info Edit Card (cr=24, shadow 0,4,14 #000@0.06)
                    ElyraCard(
                      radius: 24,
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 18),
                      shadows: const [
                        BoxShadow(
                          color: Color(0x0F000000),
                          offset: Offset(0, 4),
                          blurRadius: 14,
                        ),
                      ],
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 44,
                                height: 44,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: ElyraColors.dark,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Text(
                                  emblemLetter,
                                  style: ElyraText.h1(
                                    size: widget.counterNumber == 1 ? 21 : 16,
                                    color: plan.accentOnDark,
                                    letterSpacing: 0,
                                    height: 1,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      widget.outlet.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: ElyraText.body(
                                        size: 15,
                                        weight: FontWeight.w700,
                                        color: ElyraColors.textPrimary,
                                        height: 19 / 15,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '$counterLabel · ${formatRp(widget.outlet.todayRevenue)} today',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: ElyraText.body(
                                        size: 11.5,
                                        color: ElyraColors.textBodyMuted,
                                        height: 14 / 11.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                width: 52,
                                height: 24,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: plan.accentSoft,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  'Edit',
                                  style: ElyraText.body(
                                    size: 11,
                                    weight: FontWeight.w700,
                                    color: editBadgeTextColor,
                                    height: 1,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          const Divider(color: Color(0xFFF2F2F5), height: 1),
                          const SizedBox(height: 11),
                          Text(
                            'Outlet Name',
                            style: ElyraText.body(
                              size: 12,
                              weight: FontWeight.w600,
                              color: ElyraColors.textLabel,
                              height: 15 / 12,
                            ),
                          ),
                          const SizedBox(height: 4),
                          SizedBox(
                            height: 42,
                            child: TextField(
                              controller: _nameCtrl,
                              style: ElyraText.body(
                                size: 13.5,
                                weight: FontWeight.w600,
                                color: ElyraColors.textPrimary,
                              ),
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: ElyraColors.surfaceMuted,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 10,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  borderSide: const BorderSide(
                                    color: ElyraColors.border,
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                  borderSide: const BorderSide(
                                    color: ElyraColors.border,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Outlet Address',
                            style: ElyraText.body(
                              size: 12,
                              weight: FontWeight.w600,
                              color: ElyraColors.textLabel,
                              height: 15 / 12,
                            ),
                          ),
                          const SizedBox(height: 4),
                          TextField(
                            controller: _addressCtrl,
                            minLines: 2,
                            maxLines: 2,
                            style: ElyraText.body(
                              size: 12.5,
                              color: ElyraColors.textPrimary,
                              height: 18 / 12.5,
                            ),
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: ElyraColors.surfaceMuted,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 10,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14),
                                borderSide: const BorderSide(
                                  color: ElyraColors.border,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14),
                                borderSide: const BorderSide(
                                  color: ElyraColors.border,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    // OD Registered Staff Card (`34058`)
                    ElyraCard(
                      radius: 24,
                      padding: const EdgeInsets.only(top: 13, bottom: 6),
                      shadows: const [
                        BoxShadow(
                          color: Color(0x0F000000),
                          offset: Offset(0, 4),
                          blurRadius: 14,
                        ),
                      ],
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'Registered Staff',
                                    style: ElyraText.body(
                                      size: 14,
                                      weight: FontWeight.w700,
                                      color: ElyraColors.textPrimary,
                                      height: 18 / 14,
                                    ),
                                  ),
                                ),
                                Container(
                                  width: 56,
                                  height: 22,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: ElyraColors.surfaceMuted,
                                    borderRadius: BorderRadius.circular(11),
                                  ),
                                  child: Text(
                                    '${staffRoleLabel.length} staff',
                                    style: ElyraText.body(
                                      size: 11,
                                      weight: FontWeight.w700,
                                      color: ElyraColors.textBodyMuted,
                                      height: 1,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 7),
                          for (var i = 0; i < staffRoleLabel.length; i++) ...[
                            if (i > 0)
                              const Padding(
                                padding: EdgeInsets.only(left: 62, right: 16),
                                child: Divider(
                                  color: Color(0xFFF2F2F5),
                                  height: 1,
                                ),
                              ),
                            SizedBox(
                              height: 52,
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 16),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 36,
                                      height: 36,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        color: staffRoleLabel[i].$5,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Text(
                                        staffRoleLabel[i].$1,
                                        style: ElyraText.body(
                                          size: 12,
                                          weight: FontWeight.w700,
                                          color: staffRoleLabel[i].$6,
                                          height: 1,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            staffRoleLabel[i].$2,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: ElyraText.body(
                                              size: 13,
                                              weight: FontWeight.w700,
                                              color: ElyraColors.textPrimary,
                                              height: 16 / 13,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            staffRoleLabel[i].$3,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: ElyraText.body(
                                              size: 11,
                                              color: ElyraColors.textBodyMuted,
                                              height: 14 / 11,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      height: 22,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                      ),
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        color: staffRoleLabel[i].$7,
                                        borderRadius: BorderRadius.circular(11),
                                      ),
                                      child: Text(
                                        staffRoleLabel[i].$4,
                                        style: ElyraText.body(
                                          size: 10.5,
                                          weight: FontWeight.w700,
                                          color: staffRoleLabel[i].$8,
                                          height: 1,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    // OD Save Button (`34085`): h=52, cr=26
                    ElyraPrimaryButton.plan(
                      plan: plan,
                      label: 'Save Changes',
                      height: 52,
                      fontSize: 15,
                      onPressed: () {
                        final newName = _nameCtrl.text.trim();
                        final newAddr = _addressCtrl.text.trim();
                        if (newName.isNotEmpty) {
                          store.updateOutlet(
                            widget.outlet.id,
                            name: newName,
                            address: newAddr.isEmpty
                                ? widget.outlet.address
                                : newAddr,
                          );
                        }
                        Navigator.of(context).pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Updated $newName'),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    // OD Danger Zone Card (`34087`): white, cr=24, border #FECACA
                    ElyraCard(
                      radius: 24,
                      borderColor: const Color(0xFFFECACA),
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 22),
                      shadows: const [
                        BoxShadow(
                          color: Color(0x0F000000),
                          offset: Offset(0, 4),
                          blurRadius: 14,
                        ),
                      ],
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'DANGER ZONE',
                            style: ElyraText.body(
                              size: 11,
                              weight: FontWeight.w800,
                              color: const Color(0xFFB91C1C),
                              height: 14 / 11,
                            ).copyWith(letterSpacing: 0.6),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Deleting this outlet removes its counters and unassigns linked staff. Past order history stays safe.',
                            style: ElyraText.body(
                              size: 11.5,
                              color: ElyraColors.textBodyMuted,
                              height: 16 / 11.5,
                            ),
                          ),
                          const SizedBox(height: 18),
                          SizedBox(
                            height: 48,
                            width: double.infinity,
                            child: Material(
                              color: ElyraColors.dangerSoft,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(24),
                                side: const BorderSide(
                                  color: Color(0xFFFECACA),
                                ),
                              ),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(24),
                                onTap: () async {
                                  final count = staffRoleLabel.length;
                                  final confirm =
                                      await showElyraDeleteConfirmDrawer(
                                    context: context,
                                    title: 'Delete this outlet?',
                                    itemName: widget.outlet.name,
                                    itemSubtitle: widget.outlet.address,
                                    previewLeading: Container(
                                      width: 44,
                                      height: 44,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        color: ElyraColors.dark,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        emblemLetter,
                                        style: ElyraText.h1(
                                          size: widget.counterNumber == 1
                                              ? 20
                                              : 15,
                                          color: plan.accentOnDark,
                                          letterSpacing: 0,
                                          height: 1,
                                        ),
                                      ),
                                    ),
                                    badgeLabel: '$count staff',
                                    badgeBg: plan.accentSoft,
                                    badgeFg: editBadgeTextColor,
                                    description:
                                        '${widget.outlet.name} has $count assigned staff members.\nDeleting it unassigns them from this outlet automatically.',
                                    confirmLabel: 'Yes, Delete Outlet',
                                  );
                                  if (confirm && context.mounted) {
                                    store.deleteOutlet(widget.outlet.id);
                                    Navigator.of(context).pop();
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          '${widget.outlet.name} deleted.',
                                        ),
                                      ),
                                    );
                                  }
                                },
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const ElyraTrashIcon(
                                      color: Color(0xFFB91C1C),
                                      size: 15,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      'Delete Outlet',
                                      style: ElyraText.body(
                                        size: 14,
                                        weight: FontWeight.w700,
                                        color: const Color(0xFFB91C1C),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
