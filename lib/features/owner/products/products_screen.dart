import 'package:flutter/material.dart';
import '../../../core/state/elyra_scope.dart';
import '../../../core/theme/elyra_plan.dart';
import '../../../core/theme/elyra_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/elyra_cards.dart';
import '../../../shared/widgets/elyra_icons.dart';
import '../../../shared/widgets/elyra_responsive.dart';
import 'ingredients_screen.dart';
import 'outlet_picker_sheet.dart';
import 'product_form_screen.dart';

/// Matches FigCraft Frame `Products` (388 / 1372 / 3125).
class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  String _category = 'All';
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final isWide = ElyraBreakpoints.isWide(context);
    const categories = ['All', 'Coffee', 'Non-Coffee', 'Pastry', 'Snacks'];

    final filtered = store.products.where((p) {
      final matchesCat = _category == 'All' || p.category == _category;
      final q = _query.trim().toLowerCase();
      final matchesQuery = q.isEmpty ||
          p.name.toLowerCase().contains(q) ||
          p.sku.toLowerCase().contains(q);
      return matchesCat && matchesQuery;
    }).toList();

    return ListView(
      padding: EdgeInsets.fromLTRB(
        isWide ? 24 : 16,
        isWide ? 20 : elyraDesignTop(context) + 4, // y=54
        isWide ? 24 : 16,
        24,
      ),
      children: [
        // Header row matching FigCraft 388 (title 26px, Ingredients pill 36h, + 40x40)
        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: plan.supportsMultiOutlet
                    ? () => showOutletPickerDrawer(context)
                    : null,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (!isWide)
                      Text(
                        'Products',
                        style: ElyraText.h1(size: 26, letterSpacing: -0.26),
                      ),
                    const SizedBox(height: 1),
                    Text(
                      '${store.products.length} active items · ${store.lowProductCount} low stock',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: ElyraText.body(
                        size: 13,
                        color: ElyraColors.textBodyMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              height: 36,
              child: ElyraCard(
                radius: 18,
                borderColor: ElyraColors.border,
                shadows: const [
                  BoxShadow(
                    color: Color(0x10000000),
                    offset: Offset(0, 3),
                    blurRadius: 10,
                  ),
                ],
                padding: const EdgeInsets.symmetric(horizontal: 12),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const IngredientsScreen()),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: plan.accent,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Ingredients',
                      style: ElyraText.body(
                        size: 12,
                        weight: FontWeight.w700,
                        color: ElyraColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),
            DecoratedBox(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: plan.accent.withValues(alpha: 0.30),
                    offset: const Offset(0, 4),
                    blurRadius: 12,
                  ),
                ],
              ),
              child: Material(
                color: plan.accent,
                shape: const CircleBorder(),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const ProductFormScreen(),
                    ),
                  ),
                  child: SizedBox(
                    width: 40,
                    height: 40,
                    child: Center(
                      child: ElyraPlusIcon(
                        size: 14,
                        strokeWidth: 2.4,
                        color: plan.onAccent,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20), // 104 → 124
        // Search Bar (370×48, cr=24)
        SizedBox(
          height: 48,
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              boxShadow: ElyraShadows.card,
            ),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              style: ElyraText.body(size: 14.5),
              decoration: InputDecoration(
                filled: true,
                fillColor: ElyraColors.surface,
                contentPadding: const EdgeInsets.symmetric(vertical: 13),
                prefixIcon: const Padding(
                  padding: EdgeInsets.only(left: 16, right: 10),
                  child: ElyraSearchIcon(),
                ),
                prefixIconConstraints:
                    const BoxConstraints(minWidth: 46, minHeight: 20),
                suffixIcon: IconButton(
                  tooltip: 'Select Outlet',
                  onPressed: plan.supportsMultiOutlet
                      ? () => showOutletPickerDrawer(context)
                      : null,
                  icon: const ElyraFilterBarsIcon(),
                ),
                hintText: 'Search menu or SKU...',
                hintStyle: ElyraText.body(
                  size: 14.5,
                  color: ElyraColors.textMuted,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16), // 172 → 188 (row y=186 w/ 2px pad)
        // Category Chips Row (h=36, cr=18, gap=8)
        SizedBox(
          height: 36,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            itemCount: categories.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (_, i) {
              final c = categories[i];
              final selected = _category == c;
              return ElyraFilterPill(
                label: c,
                selected: selected,
                onTap: () => setState(() => _category = c),
              );
            },
          ),
        ),
        const SizedBox(height: 18), // 222 → 240
        // Stock Summary Row (h=36, cr=18, gap=12)
        Row(
          children: [
            Expanded(
              child: Container(
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: ElyraColors.tealSoft,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: ElyraDotText(
                  text:
                      'In Stock: ${store.products.length - store.lowProductCount}',
                  dotColor: ElyraColors.teal,
                  textColor: ElyraColors.textDarkSoft,
                  fontSize: 12.5,
                  weight: FontWeight.w600,
                  dotSize: 8,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Container(
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: ElyraColors.amberSoft,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: ElyraDotText(
                  text: 'Low Stock: ${store.lowProductCount}',
                  dotColor: ElyraColors.danger,
                  textColor: const Color(0xFF9A3412),
                  fontSize: 12.5,
                  weight: FontWeight.w600,
                  dotSize: 8,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        // Owner product list: 90px cards, 58x58 thumb, 32x32 edit pencil button
        if (isWide)
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: ElyraBreakpoints.isDesktop(context) ? 3 : 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              mainAxisExtent: 98,
            ),
            itemCount: filtered.length,
            itemBuilder: (_, i) => _OwnerProductRow(product: filtered[i], plan: plan),
          )
        else
          for (var i = 0; i < filtered.length; i++) ...[
            _OwnerProductRow(product: filtered[i], plan: plan),
            const SizedBox(height: 12),
          ],
      ],
    );
  }
}

class _OwnerProductRow extends StatelessWidget {
  final dynamic product;
  final ElyraPlan plan;

  const _OwnerProductRow({
    required this.product,
    required this.plan,
  });

  @override
  Widget build(BuildContext context) {
    final p = product;
    return SizedBox(
      height: 90,
      child: ElyraCard(
        radius: 20,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => ProductFormScreen(product: p)),
        ),
        child: Row(
          children: [
            ElyraProductArt(name: p.name, tint: p.tintColor, size: 58),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    p.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: ElyraText.body(
                      size: 15,
                      weight: FontWeight.w700,
                      color: ElyraColors.textPrimary,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${p.category} · ${p.sku}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: ElyraText.body(
                      size: 12,
                      color: ElyraColors.textMuted,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Text(
                        formatRp(p.price),
                        style: ElyraText.body(
                          size: 14,
                          weight: FontWeight.w700,
                          color: ElyraColors.textPrimary,
                          height: 1.15,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Flexible(
                        child: Container(
                          height: 22,
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          decoration: BoxDecoration(
                            color: p.isLow
                                ? const Color(0xFFFFEDD5)
                                : ElyraColors.tealSoft,
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Flexible(
                                child: Text(
                                  p.isLow
                                      ? 'Low · ${p.stock} left'
                                      : '${p.stock} in stock',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: ElyraText.body(
                                    size: 11,
                                    weight: FontWeight.w600,
                                    color: p.isLow
                                        ? const Color(0xFF9A3412)
                                        : ElyraColors.tealText,
                                    height: 1,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Material(
              color: plan.accent,
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ProductFormScreen(product: p),
                  ),
                ),
                child: SizedBox(
                  width: 32,
                  height: 32,
                  child: Center(
                    child: ElyraPencilIcon(
                      size: 13,
                      color: plan.onAccent,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
