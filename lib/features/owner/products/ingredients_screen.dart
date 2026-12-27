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

/// Matches FigCraft Frame `Products - Ingredients Clicked` (5111).
class IngredientsScreen extends StatefulWidget {
  const IngredientsScreen({super.key});

  @override
  State<IngredientsScreen> createState() => _IngredientsScreenState();
}

class _IngredientsScreenState extends State<IngredientsScreen> {
  String _query = '';
  String _category = 'All';

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    const categories = ['All', 'Coffee & Milk', 'Syrups', 'Bakery'];

    final filtered = store.ingredients.where((ing) {
      final q = _query.trim().toLowerCase();
      final matchQ = q.isEmpty || ing.name.toLowerCase().contains(q);
      if (!matchQ) return false;
      if (_category == 'All') return true;
      final n = ing.name.toLowerCase();
      if (_category == 'Coffee & Milk') {
        return n.contains('bean') || n.contains('milk') || n.contains('matcha');
      }
      if (_category == 'Syrups') return n.contains('syrup');
      return n.contains('dough') || n.contains('croissant');
    }).toList();

    final inStock = store.ingredients.length - store.lowIngredientCount;

    return Scaffold(
      backgroundColor: ElyraColors.bg,
      body: ElyraAmbientBackdrop(
        plan: plan,
        child: Column(
          children: [
            ElyraSubPageAppBar(
              title: 'Ingredients',
              actions: [
                ElyraPill(
                  label: store.currentOutlet.name.split('·').first.trim(),
                  bg: plan.accentSoft,
                  fg: plan.accentText,
                  fontSize: 11.5,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                ),
              ],
            ),
            Expanded(
              child: ElyraContentMaxWidth(
                maxWidth: 820,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                  children: [
                    SizedBox(
                      height: 46,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(23),
                          boxShadow: ElyraShadows.card,
                        ),
                        child: TextField(
                          onChanged: (v) => setState(() => _query = v),
                          style: ElyraText.body(size: 14),
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: ElyraColors.surface,
                            contentPadding:
                                const EdgeInsets.symmetric(vertical: 12),
                            prefixIcon: const Icon(
                              Icons.search_rounded,
                              size: 20,
                              color: ElyraColors.textMuted,
                            ),
                            hintText: 'Search ingredient or SKU...',
                            hintStyle: ElyraText.body(
                              size: 14,
                              color: ElyraColors.textMuted,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(23),
                              borderSide: BorderSide.none,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(23),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    // Dark Raw Stock Summary Hero Card
                    DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: ElyraShadows.hero,
                      ),
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
                        decoration: BoxDecoration(
                          color: ElyraColors.dark,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Raw Stock · ${store.currentOutlet.name.split('·').first.trim()}',
                              style: ElyraText.body(
                                size: 12,
                                color: const Color(0xFFB0B3B8),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${store.ingredients.length} ingredients',
                              style: ElyraText.h1(
                                size: 24,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 18,
                              children: [
                                ElyraDotText(
                                  text: '$inStock In Stock',
                                  dotColor: ElyraColors.teal,
                                  textColor: const Color(0xFF5EEAD4),
                                  fontSize: 12,
                                  weight: FontWeight.w600,
                                ),
                                ElyraDotText(
                                  text: '${store.lowIngredientCount} Low Stock',
                                  dotColor: plan.accentOnDark,
                                  textColor: plan.accentOnDark,
                                  fontSize: 12,
                                  weight: FontWeight.w600,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      height: 36,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        clipBehavior: Clip.none,
                        itemCount: categories.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 8),
                        itemBuilder: (_, i) => ElyraFilterPill(
                          label: categories[i],
                          selected: _category == categories[i],
                          onTap: () =>
                              setState(() => _category = categories[i]),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    for (var i = 0; i < filtered.length; i++) ...[
                      Builder(builder: (_) {
                        final ing = filtered[i];
                        return ElyraCard(
                          radius: 20,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 14,
                          ),
                          borderColor: ing.isLow ? plan.accent : null,
                          borderWidth: ing.isLow ? 1.4 : 1,
                          onTap: () =>
                              _openIngredientSheet(context, existing: ing),
                          child: Row(
                            children: [
                              ElyraIconBadge(
                                icon: Icons.science_outlined,
                                bg: ing.isLow
                                    ? ElyraColors.amberSoft
                                    : ElyraColors.tealSoft,
                                fg: ing.isLow
                                    ? ElyraColors.amberDeep
                                    : ElyraColors.tealText,
                                size: 42,
                                radius: 13,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      ing.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: ElyraText.h3(size: 14),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      'ING-00${i + 1} · ${formatRp(ing.costPerUnit)}/${ing.unit}',
                                      style: ElyraText.body(
                                        size: 11.5,
                                        color: ElyraColors.textMuted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    '${ing.stock.toStringAsFixed(0)} ${ing.unit}',
                                    style: ElyraText.h3(size: 13.5),
                                  ),
                                  const SizedBox(height: 4),
                                  ElyraPill(
                                    label:
                                        ing.isLow ? 'Low Stock' : 'In Stock',
                                    bg: ing.isLow
                                        ? const Color(0xFFFFEDD5)
                                        : ElyraColors.tealSoft,
                                    fg: ing.isLow
                                        ? const Color(0xFF9A3412)
                                        : ElyraColors.tealText,
                                    fontSize: 10.5,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 9,
                                      vertical: 3,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(width: 10),
                              Material(
                                color: plan.accent,
                                shape: const CircleBorder(),
                                child: InkWell(
                                  customBorder: const CircleBorder(),
                                  onTap: () => _openIngredientSheet(
                                    context,
                                    existing: ing,
                                  ),
                                  child: SizedBox(
                                    width: 34,
                                    height: 34,
                                    child: Icon(
                                      Icons.edit_outlined,
                                      size: 16,
                                      color: plan.onAccent,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                      const SizedBox(height: 10),
                    ],
                  ],
                ),
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: ElyraPrimaryButton.plan(
                  plan: plan,
                  label: '+ Add Ingredient',
                  height: 52,
                  onPressed: () => _openIngredientSheet(context),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openIngredientSheet(BuildContext context, {Ingredient? existing}) {
    final store = context.elyra;
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final stockCtrl = TextEditingController(
      text: (existing?.stock ?? 500).toStringAsFixed(0),
    );
    final unitCtrl = TextEditingController(text: existing?.unit ?? 'g');

    showElyraDrawer<void>(
      context: context,
      builder: (ctx) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            existing == null ? 'Add Ingredient' : 'Edit Ingredient',
            style: ElyraText.h2(size: 20),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: nameCtrl,
            decoration: const InputDecoration(labelText: 'Ingredient Name'),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: stockCtrl,
                  keyboardType: TextInputType.number,
                  decoration:
                      const InputDecoration(labelText: 'Current Stock'),
                ),
              ),
              const SizedBox(width: 10),
              SizedBox(
                width: 100,
                child: TextField(
                  controller: unitCtrl,
                  decoration: const InputDecoration(labelText: 'Unit'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ElyraPrimaryButton.plan(
            plan: store.plan,
            label: existing == null ? 'Add Ingredient' : 'Save Changes',
            onPressed: () {
              final name = nameCtrl.text.trim();
              if (name.isEmpty) return;
              final item = Ingredient(
                id: existing?.id ??
                    'ing-${DateTime.now().millisecondsSinceEpoch}',
                name: name,
                unit: unitCtrl.text.trim().isEmpty ? 'g' : unitCtrl.text.trim(),
                stock: double.tryParse(stockCtrl.text.trim()) ?? 500,
                minStock: existing?.minStock ?? 200,
                costPerUnit: existing?.costPerUnit ?? 150,
              );
              store.saveIngredient(item, isNew: existing == null);
              Navigator.of(ctx).pop();
            },
          ),
          if (existing != null) ...[
            const SizedBox(height: 10),
            ElyraPrimaryButton(
              label: 'Delete Ingredient',
              bg: ElyraColors.dangerSoft,
              fg: const Color(0xFFB91C1C),
              height: 48,
              showShadow: false,
              onPressed: () async {
                Navigator.of(ctx).pop();
                final ok = await showElyraDeleteConfirmDrawer(
                  context: context,
                  title: 'Delete this ingredient?',
                  itemName: existing.name,
                  itemSubtitle:
                      'Min ${existing.minStock.toStringAsFixed(0)} ${existing.unit} · ${formatRp(existing.costPerUnit)}/${existing.unit}',
                  previewLeading: ElyraIconBadge(
                    icon: Icons.science_outlined,
                    bg: existing.isLow
                        ? ElyraColors.amberSoft
                        : ElyraColors.tealSoft,
                    fg: existing.isLow
                        ? ElyraColors.amberText
                        : ElyraColors.tealText,
                    size: 44,
                    radius: 12,
                  ),
                  badgeLabel:
                      '${existing.stock.toStringAsFixed(0)} ${existing.unit}',
                  badgeBg: existing.isLow
                      ? ElyraColors.amberSoft
                      : ElyraColors.tealSoft,
                  badgeFg: existing.isLow
                      ? ElyraColors.amberDeep
                      : ElyraColors.tealText,
                  description:
                      '${existing.name} may be linked to product recipes. Deleting it unlinks those recipes automatically.',
                  confirmLabel: 'Yes, Delete Ingredient',
                );
                if (ok && context.mounted) {
                  store.deleteIngredient(existing.id);
                }
              },
            ),
          ],
        ],
      ),
    );
  }
}
