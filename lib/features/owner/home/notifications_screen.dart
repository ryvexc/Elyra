import 'package:flutter/material.dart';
import '../../../core/state/elyra_scope.dart';
import '../../../core/theme/elyra_plan.dart';
import '../../../core/theme/elyra_tokens.dart';
import '../../../shared/widgets/elyra_ambient_header.dart';
import '../../../shared/widgets/elyra_cards.dart';

/// Matches FigCraft Frame `Home - Notification Clicked` (2102).
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  int _filter = 0; // 0 = All, 1 = Unread, 2 = Stock Alerts

  @override
  Widget build(BuildContext context) {
    final store = context.elyra;
    final plan = store.plan;
    final all = store.notifications;
    final unreadCount = store.unreadNotificationCount;
    final filtered = all.where((n) {
      if (_filter == 1) return n.unread;
      if (_filter == 2) return n.isAlert;
      return true;
    }).toList();

    return Scaffold(
      backgroundColor: ElyraColors.bg,
      body: ElyraAmbientBackdrop(
        plan: plan,
        child: Column(
          children: [
              ElyraSubPageAppBar(
                title: 'Notifications',
                actions: [
                  TextButton(
                    onPressed: store.markAllNotificationsRead,
                    child: Text(
                      'Mark all read',
                      style: ElyraText.body(
                        size: 12.5,
                        weight: FontWeight.w700,
                        color: plan.accentText,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 38,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    ElyraFilterPill(
                      label: 'All',
                      selected: _filter == 0,
                      onTap: () => setState(() => _filter = 0),
                    ),
                    const SizedBox(width: 8),
                    ElyraFilterPill(
                      label: 'Unread ($unreadCount)',
                      selected: _filter == 1,
                      onTap: () => setState(() => _filter = 1),
                    ),
                    const SizedBox(width: 8),
                    ElyraFilterPill(
                      label: 'Stock Alerts',
                      selected: _filter == 2,
                      onTap: () => setState(() => _filter = 2),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 28),
                  itemCount: filtered.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (_, i) {
                    final n = filtered[i];
                    final highlight = n.unread && n.isAlert;
                    final (iconBg, iconFg, icon) = n.isAlert
                        ? (
                            ElyraColors.amberSoft,
                            ElyraColors.amberText,
                            Icons.inventory_2_outlined,
                          )
                        : n.title.toLowerCase().contains('qris') ||
                                n.title.toLowerCase().contains('payment')
                            ? (
                                ElyraColors.tealSoft,
                                ElyraColors.teal,
                                Icons.payments_outlined,
                              )
                            : n.title.toLowerCase().contains('report')
                                ? (
                                    ElyraColors.plumSoft,
                                    ElyraColors.plum,
                                    Icons.bar_chart_rounded,
                                  )
                                : (
                                    ElyraColors.surfaceMuted,
                                    ElyraColors.dark,
                                    Icons.schedule_rounded,
                                  );

                    return ElyraCard(
                      radius: 22,
                      padding: const EdgeInsets.all(16),
                      borderColor: highlight ? plan.accent : null,
                      borderWidth: highlight ? 1.5 : 1,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ElyraIconBadge(
                            icon: icon,
                            bg: iconBg,
                            fg: iconFg,
                            size: 46,
                            radius: 14,
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        n.title,
                                        style: ElyraText.h3(size: 14.5),
                                      ),
                                    ),
                                    if (n.unread)
                                      Container(
                                        width: 8,
                                        height: 8,
                                        margin: const EdgeInsets.only(left: 8),
                                        decoration: const BoxDecoration(
                                          color: ElyraColors.danger,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  n.body,
                                  style: ElyraText.body(
                                    size: 12.5,
                                    color: ElyraColors.textBodyMuted,
                                    height: 1.38,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  n.time,
                                  style: ElyraText.body(
                                    size: 11.5,
                                    color: ElyraColors.textMuted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
      ),
    );
  }
}
