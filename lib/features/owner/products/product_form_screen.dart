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

class ProductFormScreen extends StatefulWidget {
  final Product? product;

  const ProductFormScreen({super.key, this.product});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _skuCtrl;
  late final TextEditingController _priceCtrl;
  late final TextEditingController _stockCtrl;
  late String _category;
  late List<RecipeItem> _recipe;

  bool get _isEditing => widget.product != null;

  @override
  void initState() {
    super.initState();
    final p = widget.product;
    _nameCtrl = TextEditingController(text: p?.name ?? '');
    _skuCtrl = TextEditingController(text: p?.sku ?? 'SKU-055');
    _priceCtrl = TextEditingController(text: (p?.price ?? 30000).toString());
    _stockCtrl = TextEditingController(text: (p?.stock ?? 20).toString());
    _category = p?.category ?? 'Coffee';
    _recipe = List<RecipeItem>.from(p?.recipe ?? const []);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _skuCtrl.dispose();
    _priceCtrl.dispose();
    _stockCtrl.dispose();
    super.dispose();
  }

  void _save() {
    final store = context.elyra;
    final name = _nameCtrl.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a product name.')),
      );
      return;
    }
    final price = int.tryParse(_priceCtrl.text.trim()) ?? 25000;
    final stock = int.tryParse(_stockCtrl.text.trim()) ?? 10;
    final existing = widget.product;
    final product = Product(
      id: existing?.id ?? 'prd-${DateTime.now().millisecondsSinceEpoch}',
      sku: _skuCtrl.text.trim(),
      name: name,
      category: _category,
      price: price,
      stock: stock,
      noteHint: existing?.noteHint ?? 'Standard',
      tintColor: existing?.tintColor ?? store.plan.accentSoft,
      iconColor: existing?.iconColor ?? store.plan.accentText,
      icon: existing?.icon ?? Icons.local_cafe_rounded,
      recipe: _recipe,
    );
    store.saveProduct(product, isNew: !_isEditing);
    Navigator.of(context).pop();
  }

  Future<void> _confirmDelete() async {
    final p = widget.product!;
    final confirmed = await showElyraDeleteConfirmDrawer(
      context: context,
      title: 'Delete this product?',
      itemName: p.name,
      itemSubtitle: '${p.category} · ${p.sku} · ${formatRp(p.price)}',
      previewLeading: ElyraProductArt(
        name: p.name,
        tint: p.tintColor,
        size: 44,
      ),
      badgeLabel: '${p.stock} left',
      badgeBg: p.isLow ? ElyraColors.amberSoft : ElyraColors.tealSoft,
      badgeFg: p.isLow ? ElyraColors.amberDeep : ElyraColors.tealText,
      description:
          'This removes ${p.name} from your catalog and stops deducting its recipe. Past orders stay safe.',
      confirmLabel: 'Yes, Delete Product',
    );
    if (confirmed && mounted) {
      context.elyra.deleteProduct(p.id);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    const categories = ['Coffee', 'Non-Coffee', 'Pastry'];

    return ElyraSubPageScaffold(
      plan: plan,
      title: _isEditing ? 'Edit Product' : 'Add Product',
      actions: [
        if (_isEditing)
          IconButton(
            onPressed: _confirmDelete,
            icon: const ElyraTrashIcon(
              size: 17,
              color: ElyraColors.danger,
            ),
          ),
      ],
      body: ElyraContentMaxWidth(
        maxWidth: 760,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 10, 18, 32),
          children: [
            ElyraCard(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('PRODUCT INFO', style: ElyraText.label()),
                  const SizedBox(height: 12),
                  Text('Product Name', style: ElyraText.h3(size: 12.5)),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _nameCtrl,
                    decoration: const InputDecoration(
                      hintText: 'e.g., Caramel Macchiato',
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('SKU Code', style: ElyraText.h3(size: 12.5)),
                            const SizedBox(height: 6),
                            TextField(controller: _skuCtrl),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Stock Qty', style: ElyraText.h3(size: 12.5)),
                            const SizedBox(height: 6),
                            TextField(
                              controller: _stockCtrl,
                              keyboardType: TextInputType.number,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text('Selling Price (Rp)', style: ElyraText.h3(size: 12.5)),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _priceCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(prefixText: '  Rp  '),
                  ),
                  const SizedBox(height: 14),
                  Text('Category', style: ElyraText.h3(size: 12.5)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final c in categories)
                        ChoiceChip(
                          label: Text(c),
                          showCheckmark: false,
                          selected: _category == c,
                          selectedColor: ElyraColors.dark,
                          backgroundColor: ElyraColors.surfaceMuted,
                          shape: const StadiumBorder(),
                          side: BorderSide(
                            color: _category == c
                                ? ElyraColors.dark
                                : ElyraColors.border,
                          ),
                          labelStyle: ElyraText.body(
                            size: 12,
                            weight: FontWeight.w600,
                            color: _category == c
                                ? Colors.white
                                : ElyraColors.textDarkSoft,
                          ),
                          onSelected: (_) => setState(() => _category = c),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Ingredients Recipe Card
            ElyraCard(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'INGREDIENTS RECIPE',
                          style: ElyraText.label(),
                        ),
                      ),
                      TextButton.icon(
                        onPressed: _showAddRecipeIngredient,
                        icon: Icon(
                          Icons.add_rounded,
                          size: 17,
                          color: plan.accentText,
                        ),
                        label: Text(
                          'Add',
                          style: ElyraText.body(
                            size: 12.5,
                            weight: FontWeight.w700,
                            color: plan.accentText,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (_recipe.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Text(
                        'No ingredients linked yet. Add ingredients to auto-deduct stock per sale.',
                        style: ElyraText.body(color: ElyraColors.textMuted),
                      ),
                    )
                  else
                    for (var i = 0; i < _recipe.length; i++) ...[
                      Builder(builder: (_) {
                        final item = _recipe[i];
                        final ing = store.ingredients.firstWhere(
                          (x) => x.id == item.ingredientId,
                          orElse: () => store.ingredients.first,
                        );
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Row(
                            children: [
                              ElyraIconBadge(
                                icon: Icons.science_outlined,
                                bg: plan.accentSoft,
                                fg: plan.accentText,
                                size: 36,
                                radius: 10,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  ing.name,
                                  style: ElyraText.h3(size: 13.5),
                                ),
                              ),
                              ElyraPill(
                                label:
                                    '${item.quantity.toStringAsFixed(0)} ${ing.unit}',
                                bg: ElyraColors.surfaceMuted,
                                fg: ElyraColors.textPrimary,
                                borderColor: ElyraColors.border,
                              ),
                              IconButton(
                                onPressed: () =>
                                    setState(() => _recipe.removeAt(i)),
                                icon: const Icon(
                                  Icons.close_rounded,
                                  size: 18,
                                  color: ElyraColors.textMuted,
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                ],
              ),
            ),
            const SizedBox(height: 22),
            ElyraPrimaryButton.plan(
              plan: plan,
              label: _isEditing ? 'Save Changes' : 'Create Product',
              onPressed: _save,
            ),
            if (_isEditing) ...[
              const SizedBox(height: 10),
              ElyraOutlineButton(
                label: 'Delete Product',
                icon: Icons.delete_outline_rounded,
                fg: ElyraColors.danger,
                borderColor: ElyraColors.danger.withValues(alpha: 0.4),
                onPressed: _confirmDelete,
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _showAddRecipeIngredient() {
    final store = context.elyra;
    showElyraDrawer<void>(
      context: context,
      builder: (ctx) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Link Ingredient', style: ElyraText.h2(size: 20)),
          const SizedBox(height: 12),
          for (final ing in store.ingredients) ...[
            ElyraCard(
              onTap: () {
                setState(() {
                  _recipe.add(RecipeItem(ingredientId: ing.id, quantity: 10));
                });
                Navigator.of(ctx).pop();
              },
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Expanded(
                    child: Text(ing.name, style: ElyraText.h3(size: 13.5)),
                  ),
                  Text(
                    '${ing.stock.toStringAsFixed(0)} ${ing.unit}',
                    style: ElyraText.body(
                      size: 12,
                      color: ElyraColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }
}
