import 'package:flutter/material.dart';
import '../../../core/state/elyra_scope.dart';
import '../../../core/theme/elyra_plan.dart';
import '../../../core/theme/elyra_tokens.dart';
import '../../../shared/widgets/elyra_cards.dart';
import '../../../shared/widgets/elyra_icons.dart';
import '../../../shared/widgets/elyra_responsive.dart';

/// Matches FigCraft Frame `Reports` (617 / 1601 / 3354).
class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  int _period = 1; // 0: Today, 1: Week, 2: Month

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final isWide = ElyraBreakpoints.isWide(context);

    final (revTitle, revValue, delta, tx, avg, profit, topItem) =
        switch (_period) {
      0 => (
          'Daily Gross Revenue',
          'Rp 2.450.000',
          '+14.2%',
          '48',
          'Rp 51.041',
          'Rp 1.320.000',
          'Oat Latte',
        ),
      2 => (
          'Monthly Gross Revenue',
          'Rp 68.420.000',
          '+22.6%',
          '1.140',
          'Rp 60.017',
          'Rp 26.800.000',
          'Oat Latte',
        ),
      _ => (
          'Weekly Gross Revenue',
          'Rp 16.840.000',
          '+18.4%',
          '284',
          'Rp 59.295',
          'Rp 6.420.000',
          'Oat Latte',
        ),
    };

    return ListView(
      padding: EdgeInsets.fromLTRB(
        isWide ? 24 : 16,
        isWide ? 20 : elyraDesignTop(context) + 4, // y=54
        isWide ? 24 : 16,
        24,
      ),
      children: [
        // Header + Export button (40x40 pure white + shadow)
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!isWide)
                    Text(
                      'Reports',
                      style: ElyraText.h1(size: 26, letterSpacing: -0.26),
                    ),
                  const SizedBox(height: 1),
                  Text(
                    '${store.currentOutlet.name.split('·').first.trim()} · Dec 2026',
                    style: ElyraText.body(
                      size: 13,
                      color: ElyraColors.textBodyMuted,
                    ),
                  ),
                ],
              ),
            ),
            DecoratedBox(
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Color(0x12000000),
                    offset: Offset(0, 3),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Material(
                color: ElyraColors.surface,
                shape: const CircleBorder(),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Report PDF/Excel exported (demo).'),
                      ),
                    );
                  },
                  child: const SizedBox(
                    width: 40,
                    height: 40,
                    child: Center(child: ElyraExportIcon()),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20), // 104 → 124
        // Segmented Control (370×44, cr=22, #EFEFEF, active white + shadow)
        Container(
          height: 44,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: const Color(0xFFEFEFEF),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Row(
            children: [
              for (final (i, label) in [
                (0, 'Today'),
                (1, 'Week'),
                (2, 'Month'),
              ])
                Expanded(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: _period == i
                          ? ElyraColors.surface
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: _period == i
                          ? const [
                              BoxShadow(
                                color: Color(0x12000000),
                                offset: Offset(0, 2),
                                blurRadius: 8,
                              ),
                            ]
                          : null,
                    ),
                    child: Material(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(18),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(18),
                        onTap: () => setState(() => _period = i),
                        child: Center(
                          child: Text(
                            label,
                            style: ElyraText.body(
                              size: 13,
                              weight: _period == i
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              color: _period == i
                                  ? ElyraColors.textPrimary
                                  : ElyraColors.textSecondary,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        // Dark Revenue Chart Card (370×228, cr=24, hero shadow)
        DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            boxShadow: ElyraShadows.hero,
          ),
          child: Container(
            constraints: const BoxConstraints(minHeight: 228),
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
            decoration: BoxDecoration(
              color: ElyraColors.dark,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  revTitle,
                  style: ElyraText.body(
                    size: 12,
                    weight: FontWeight.w500,
                    color: const Color(0xFFB0B3B8),
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  revValue,
                  style: ElyraText.h1(
                    size: 26,
                    color: Colors.white,
                    letterSpacing: -0.26,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Container(
                      height: 22,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: ElyraColors.teal.withValues(alpha: 0.19),
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: Text(
                        delta,
                        style: ElyraText.body(
                          size: 11,
                          weight: FontWeight.w700,
                          color: const Color(0xFF5EEAD4),
                          height: 1,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'vs last ${_period == 0 ? 'day' : _period == 2 ? 'month' : 'week'}',
                      style: ElyraText.body(
                        size: 12,
                        color: const Color(0xFFB0B3B8),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 98,
                  child: _DarkReportBars(accentColor: plan.accentOnDark),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),
        // 2x2 KPI Bento Grid (each 179×96, cr=20, gap=12)
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: isWide ? 4 : 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            mainAxisExtent: 96,
          ),
          itemCount: 4,
          itemBuilder: (_, i) => switch (i) {
            0 => _ReportKpiTile(
                dotColor: ElyraColors.amber,
                label: 'Transactions',
                value: tx,
                valueSize: 20,
                sub: '+12% vs last wk',
                subColor: ElyraColors.tealText,
              ),
            1 => _ReportKpiTile(
                dotColor: ElyraColors.teal,
                label: 'Avg. Order',
                value: avg,
                valueSize: 20,
                sub: '+5.4% growth',
                subColor: ElyraColors.tealText,
              ),
            2 => _ReportKpiTile(
                dotColor: ElyraColors.plum,
                label: 'Net Profit',
                value: profit,
                valueSize: 18.5,
                sub: '38.1% margin',
                subColor: ElyraColors.plum,
              ),
            _ => _ReportKpiTile(
                dotColor: ElyraColors.amber,
                label: 'Top Item',
                value: topItem,
                valueSize: 19,
                sub: '64 cups sold',
                subColor: ElyraColors.amberText,
              ),
          },
        ),
        const SizedBox(height: 16),
        // Payment Methods Card (370×106, cr=20)
        SizedBox(
          height: 106,
          child: ElyraCard(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 14),
            radius: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Payment Methods',
                  style: ElyraText.body(
                    size: 15,
                    weight: FontWeight.w700,
                    color: ElyraColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 13),
                const Row(
                  children: [
                    Expanded(flex: 48, child: _BarSeg(color: ElyraColors.plum)),
                    SizedBox(width: 5),
                    Expanded(flex: 32, child: _BarSeg(color: ElyraColors.amber)),
                    SizedBox(width: 5),
                    Expanded(flex: 20, child: _BarSeg(color: ElyraColors.teal)),
                  ],
                ),
                const Spacer(),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: _LegendDot(
                        color: ElyraColors.plum,
                        text: 'QRIS 48%',
                      ),
                    ),
                    Flexible(
                      child: _LegendDot(
                        color: ElyraColors.amber,
                        text: 'Cash 32%',
                      ),
                    ),
                    Flexible(
                      child: _LegendDot(
                        color: ElyraColors.teal,
                        text: 'Card 20%',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _DarkReportBars extends StatelessWidget {
  final Color accentColor;

  const _DarkReportBars({required this.accentColor});

  @override
  Widget build(BuildContext context) {
    final bars = [
      ('Mon', 38.0 / 78.0, const Color(0xFF3C3E44), const Color(0xFF9CA3AF), FontWeight.w500),
      ('Tue', 50.0 / 78.0, const Color(0xFF3C3E44), const Color(0xFF9CA3AF), FontWeight.w500),
      ('Wed', 44.0 / 78.0, const Color(0xFF3C3E44), const Color(0xFF9CA3AF), FontWeight.w500),
      ('Thu', 58.0 / 78.0, const Color(0xFF3C3E44), const Color(0xFF9CA3AF), FontWeight.w500),
      ('Fri', 66.0 / 78.0, const Color(0xFF9F5878), const Color(0xFFE5E7EB), FontWeight.w600),
      ('Sat', 1.0, accentColor, accentColor, FontWeight.w700),
      ('Sun', 60.0 / 78.0, ElyraColors.teal, const Color(0xFF5EEAD4), FontWeight.w600),
    ];
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (final b in bars)
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Expanded(
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: FractionallySizedBox(
                      heightFactor: b.$2,
                      child: Container(
                        width: 28,
                        decoration: BoxDecoration(
                          color: b.$3,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(8),
                            bottom: Radius.circular(4),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  b.$1,
                  style: ElyraText.body(
                    size: 10.5,
                    weight: b.$5,
                    color: b.$4,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _ReportKpiTile extends StatelessWidget {
  final Color dotColor;
  final String label;
  final String value;
  final double valueSize;
  final String sub;
  final Color subColor;

  const _ReportKpiTile({
    required this.dotColor,
    required this.label,
    required this.value,
    required this.valueSize,
    required this.sub,
    required this.subColor,
  });

  @override
  Widget build(BuildContext context) {
    return ElyraCard(
      padding: const EdgeInsets.fromLTRB(16, 14, 14, 12),
      radius: 20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration:
                    BoxDecoration(color: dotColor, shape: BoxShape.circle),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: ElyraText.body(
                    size: 12,
                    weight: FontWeight.w500,
                    color: ElyraColors.textBodyMuted,
                    height: 1.2,
                  ),
                ),
              ),
            ],
          ),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: ElyraText.h1(size: valueSize, letterSpacing: 0, height: 1.15),
          ),
          Text(
            sub,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: ElyraText.body(
              size: 11,
              weight: FontWeight.w600,
              color: subColor,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

class _BarSeg extends StatelessWidget {
  final Color color;

  const _BarSeg({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 12,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String text;

  const _LegendDot({required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: ElyraText.body(
              size: 12,
              weight: FontWeight.w600,
              color: ElyraColors.textLabel,
            ),
          ),
        ),
      ],
    );
  }
}
