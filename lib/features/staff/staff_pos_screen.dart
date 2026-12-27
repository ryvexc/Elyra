import 'package:flutter/material.dart';
import '../../core/state/elyra_scope.dart';
import '../../core/theme/elyra_plan.dart';
import '../../core/theme/elyra_tokens.dart';
import '../../core/utils/formatters.dart';
import '../../shared/widgets/elyra_buttons.dart';
import '../../shared/widgets/elyra_cards.dart';
import '../../shared/widgets/elyra_icons.dart';
import '../../shared/widgets/elyra_responsive.dart';
import 'staff_checkout_screen.dart';

class StaffPosScreen extends StatefulWidget {
  const StaffPosScreen({super.key});

  @override
  State<StaffPosScreen> createState() => _StaffPosScreenState();
}

class _StaffPosScreenState extends State<StaffPosScreen> {
  String _category = 'Popular';
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final isWide = ElyraBreakpoints.isWide(context);
    const categories = ['Popular', 'Coffee', 'Non-Coffee', 'Pastry'];

    final filtered = store.products.where((p) {
      final matchesCat = _category == 'Popular' || p.category == _category;
      final q = _query.trim().toLowerCase();
      final matchesQ = q.isEmpty || p.name.toLowerCase().contains(q);
      return matchesCat && matchesQ;
    }).toList();

    final gridSection = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (!isWide) ...[
          Text('New Sale', style: ElyraText.h1(size: 28)),
          Text(
            'Shift #05 · ${store.currentOutlet.name.split('·').first.trim()} · Dine-in',
            style: ElyraText.body(size: 12.5, color: ElyraColors.textMuted),
          ),
          const SizedBox(height: 12),
        ],
        TextField(
          onChanged: (v) => setState(() => _query = v),
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.search_rounded),
            hintText: 'Add item by name',
            fillColor: ElyraColors.surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(ElyraRadii.pill),
              borderSide: const BorderSide(color: ElyraColors.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(ElyraRadii.pill),
              borderSide: const BorderSide(color: ElyraColors.border),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 36,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (_, i) {
              final c = categories[i];
              final sel = _category == c;
              return ElyraFilterPill(
                label: c,
                selected: sel,
                selectedColor: plan.accent,
                selectedTextColor: plan.onAccent,
                onTap: () => setState(() => _category = c),
              );
            },
          ),
        ),
        const SizedBox(height: 14),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.only(bottom: 92),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isWide
                  ? (ElyraBreakpoints.isDesktop(context) ? 3 : 2)
                  : 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: isWide ? 1.08 : 0.88,
            ),
            itemCount: filtered.length,
            itemBuilder: (_, i) {
              final p = filtered[i];
              final qty = store.qtyInCart(p.id);
              final selected = qty > 0;
              return ElyraCard(
                onTap: () => store.addToCart(p),
                padding: const EdgeInsets.all(10),
                borderColor: selected ? plan.accent : ElyraColors.border,
                borderWidth: selected ? 1.8 : 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: ElyraProductArt(
                              name: p.name,
                              tint: selected ? plan.accentTint : p.tintColor,
                              size: null,
                            ),
                          ),
                          if (selected)
                            Positioned(
                              top: 8,
                              right: 8,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: plan.accent,
                                  borderRadius: BorderRadius.circular(
                                    ElyraRadii.pill,
                                  ),
                                ),
                                child: Text(
                                  '$qty×',
                                  style: ElyraText.body(
                                    size: 11,
                                    weight: FontWeight.w800,
                                    color: plan.onAccent,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                p.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: ElyraText.h3(size: 13.5),
                              ),
                              Text(
                                formatRp(p.price),
                                style: ElyraText.body(
                                  size: 12,
                                  color: ElyraColors.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Material(
                          color: selected
                              ? plan.accent
                              : ElyraColors.surfaceMuted,
                          shape: const CircleBorder(),
                          child: InkWell(
                            customBorder: const CircleBorder(),
                            onTap: () => store.addToCart(p),
                            child: SizedBox(
                              width: 32,
                              height: 32,
                              child: Icon(
                                Icons.add_rounded,
                                size: 18,
                                color: selected
                                    ? plan.onAccent
                                    : ElyraColors.textPrimary,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );

    if (isWide) {
      return Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Expanded(flex: 12, child: gridSection),
            const SizedBox(width: 20),
            SizedBox(
              width: ElyraBreakpoints.isDesktop(context) ? 390 : 350,
              child: const _WideCartPanel(),
            ),
          ],
        ),
      );
    }

    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 0),
          child: gridSection,
        ),
        if (store.cartItemCount > 0)
          Positioned(
            left: 16,
            right: 16,
            bottom: 14,
            child: Container(
              padding: const EdgeInsets.fromLTRB(18, 12, 12, 12),
              decoration: BoxDecoration(
                color: ElyraColors.dark,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${store.cartItemCount} items in cart · Table 04',
                          style: ElyraText.body(
                            size: 11.5,
                            color: const Color(0xFFCCCCCC),
                          ),
                        ),
                        Text(
                          formatRp(store.cartSubtotal),
                          style: ElyraText.h2(
                            size: 20,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ElyraPrimaryButton.plan(
                    plan: plan,
                    label: 'Pay Now',
                    trailingIcon: Icons.arrow_forward_rounded,
                    height: 44,
                    fullWidth: false,
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const StaffCheckoutScreen(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _WideCartPanel extends StatelessWidget {
  const _WideCartPanel();

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;

    return ElyraCard(
      padding: const EdgeInsets.all(20),
      radius: ElyraRadii.xl,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Text('Current Order', style: ElyraText.h2(size: 18)),
              const Spacer(),
              if (store.cart.isNotEmpty)
                TextButton(
                  onPressed: store.clearCart,
                  child: Text(
                    'Clear',
                    style: ElyraText.body(
                      size: 12.5,
                      weight: FontWeight.w700,
                      color: ElyraColors.danger,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: ElyraPill(
                  label: 'Table 04 · Dine-in',
                  bg: ElyraColors.surfaceMuted,
                  fg: ElyraColors.textPrimary,
                  borderColor: ElyraColors.border,
                  fontSize: 11.5,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElyraPill(
                  label: store.currentCashier.name.split(' ').first,
                  bg: ElyraColors.surfaceMuted,
                  fg: ElyraColors.textPrimary,
                  borderColor: ElyraColors.border,
                  fontSize: 11.5,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Expanded(
            child: store.cart.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.shopping_bag_outlined,
                          size: 38,
                          color: ElyraColors.textDim,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Tap any menu item to add',
                          style: ElyraText.body(color: ElyraColors.textMuted),
                        ),
                        const SizedBox(height: 12),
                        ElyraOutlineButton(
                          label: 'Load Sample Order',
                          fullWidth: false,
                          onPressed: store.resetSampleCart,
                        ),
                      ],
                    ),
                  )
                : ListView.separated(
                    itemCount: store.cart.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (_, i) {
                      final item = store.cart[i];
                      return ElyraCard(
                        padding: const EdgeInsets.all(12),
                        color: i == 0
                            ? plan.accentTint
                            : ElyraColors.surfaceMuted,
                        borderColor: i == 0
                            ? plan.accent.withValues(alpha: 0.45)
                            : ElyraColors.borderSoft,
                        radius: ElyraRadii.md,
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.product.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: ElyraText.h3(size: 13.5),
                                  ),
                                  Text(
                                    '${formatRp(item.product.price)} · ${item.note}',
                                    style: ElyraText.body(
                                      size: 11,
                                      color: ElyraColors.textMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              onPressed: () =>
                                  store.decrementCart(item.product.id),
                              icon: const Icon(
                                Icons.remove_circle_outline_rounded,
                                size: 20,
                              ),
                            ),
                            Text(
                              '${item.quantity}',
                              style: ElyraText.h3(size: 13.5),
                            ),
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              onPressed: () => store.addToCart(item.product),
                              icon: const Icon(
                                Icons.add_circle_outline_rounded,
                                size: 20,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
          const Divider(height: 24),
          _TotalLine('Subtotal', formatRp(store.cartSubtotal)),
          const SizedBox(height: 6),
          _TotalLine('Tax & Service', formatRp(store.cartTaxAndService)),
          const SizedBox(height: 10),
          Row(
            children: [
              Text('Total', style: ElyraText.h2(size: 17)),
              const Spacer(),
              Text(formatRp(store.cartTotal), style: ElyraText.h2(size: 22)),
            ],
          ),
          const SizedBox(height: 14),
          ElyraPrimaryButton.plan(
            plan: plan,
            label: 'Checkout · ${formatRp(store.cartTotal)}',
            trailingIcon: Icons.arrow_forward_rounded,
            onPressed: store.cart.isEmpty
                ? null
                : () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const StaffCheckoutScreen(),
                      ),
                    ),
          ),
        ],
      ),
    );
  }
}

class _TotalLine extends StatelessWidget {
  final String label;
  final String value;

  const _TotalLine(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: ElyraText.body(size: 12.5, color: ElyraColors.textMuted),
        ),
        const Spacer(),
        Text(
          value,
          style: ElyraText.body(size: 12.5, weight: FontWeight.w700),
        ),
      ],
    );
  }
}
