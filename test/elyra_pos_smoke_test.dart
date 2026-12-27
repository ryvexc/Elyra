import 'package:elyra_pos_v1/app.dart';
import 'package:elyra_pos_v1/core/state/elyra_models.dart';
import 'package:elyra_pos_v1/core/state/elyra_store.dart';
import 'package:elyra_pos_v1/core/theme/elyra_plan.dart';
import 'package:elyra_pos_v1/features/auth/forgot_password_screen.dart';
import 'package:elyra_pos_v1/features/auth/staff_pin_screen.dart';
import 'package:elyra_pos_v1/features/owner/more/outlet_detail_screen.dart';
import 'package:elyra_pos_v1/features/owner/more/outlets_screen.dart';
import 'package:elyra_pos_v1/features/staff/staff_checkout_screen.dart';
import 'package:elyra_pos_v1/shared/widgets/elyra_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Auth drawers, Staff PIN page, and Forgot Password match FigCraft',
      (tester) async {
    tester.view.physicalSize = const Size(402, 874);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final store = ElyraStore()..setMode(AppMode.auth);
    await tester.pumpWidget(ElyraPosApp(store: store));
    await tester.pumpAndSettle();

    // Preference drawer with 3 mascot cards
    await tester.tap(find.text('EN'));
    await tester.pumpAndSettle();
    expect(find.text('Choose your preference'), findsOneWidget);
    expect(find.text('Elyra Pro'), findsOneWidget);
    expect(find.text('Elyra Lite'), findsOneWidget);
    await tester.ensureVisible(find.text('Sign In Instead'));
    await tester.tap(find.text('Sign In Instead'));
    await tester.pumpAndSettle();

    // Create Account drawer
    final createFinder =
        find.textContaining('Create account', findRichText: true);
    await tester.ensureVisible(createFinder);
    await tester.tap(createFinder);
    await tester.pumpAndSettle();
    expect(find.text('Create Elyra Account'), findsOneWidget);
    expect(find.text('Switch to Elyra Pro'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.close_rounded));
    await tester.pumpAndSettle();

    // Staff PIN full-screen dark page
    await tester.tap(find.text('Staff PIN'));
    await tester.pumpAndSettle();
    expect(find.byType(StaffPinScreen), findsOneWidget);
    expect(find.text('Enter your 6-digit PIN'), findsOneWidget);
    expect(find.text('Clear'), findsOneWidget);
    await tester.tap(find.text('Use email & password instead'));
    await tester.pumpAndSettle();

    // Forgot Password full-screen page
    await tester.tap(find.text('Forgot password?'));
    await tester.pumpAndSettle();
    expect(find.byType(ForgotPasswordScreen), findsOneWidget);
    expect(find.text('Reset your password'), findsOneWidget);
    await tester.tap(find.byType(ElyraBackArrow).first);
    await tester.pumpAndSettle();

    // Sign in -> Owner shell
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();
    expect(find.text("Today's Sales"), findsOneWidget);

    await tester.tap(find.text('Orders'));
    await tester.pumpAndSettle();
    expect(find.text('Shift #05 Total Sales'), findsOneWidget);

    await tester.tap(find.text('Reports'));
    await tester.pumpAndSettle();
    expect(find.text('Weekly Gross Revenue'), findsOneWidget);

    await tester.tap(find.text('More'));
    await tester.pumpAndSettle();
    expect(find.text('PRO'), findsOneWidget);
    expect(find.text('Switch to Staff POS Mode'), findsNothing);

    // Outlets -> Outlet Detail -> Delete Outlet drawer
    await tester.tap(find.text('Outlets & Counters'));
    await tester.pumpAndSettle();
    expect(find.byType(OutletsScreen), findsOneWidget);
    await tester.tap(find.text('Main Outlet · Senopati'));
    await tester.pumpAndSettle();
    expect(find.byType(OutletDetailScreen), findsOneWidget);
    expect(find.text('Registered Staff'), findsOneWidget);
    expect(find.text('DANGER ZONE'), findsOneWidget);
    await tester.ensureVisible(find.text('Delete Outlet'));
    await tester.tap(find.text('Delete Outlet'));
    await tester.pumpAndSettle();
    expect(find.text('Delete this outlet?'), findsOneWidget);
    expect(find.text('Yes, Delete Outlet'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
  });

  testWidgets('Wide Screen Owner dashboard & Staff split checkout render',
      (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final store = ElyraStore()
      ..setPlan(ElyraPlan.pro)
      ..setMode(AppMode.owner);
    await tester.pumpWidget(ElyraPosApp(store: store));
    await tester.pumpAndSettle();

    expect(find.text('7-Day Sales Trend'), findsOneWidget);
    expect(find.text('Outlet Split (Today)'), findsOneWidget);

    store.setMode(AppMode.staff);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Checkout · Rp 92.000'));
    await tester.pumpAndSettle();
    expect(find.byType(StaffCheckoutScreen), findsOneWidget);

    // Cash confirm (Slide-to-Confirm)
    await tester.tap(find.text('Review & Pay · Rp 92.000'));
    await tester.pumpAndSettle();
    expect(find.text('Confirm Payment · Cash'), findsOneWidget);
    expect(find.text('Slide to confirm · Rp 92.000'), findsOneWidget);

    // QRIS dedicated screen -> Payment Successful!
    await tester.tap(find.text('Back to Checkout'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('QRIS'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Review & Pay · Rp 92.000'));
    await tester.pumpAndSettle();
    expect(find.text('Waiting for payment'), findsOneWidget);
    await tester.tap(find.text('Check Payment Status'));
    await tester.pumpAndSettle();
    expect(find.text('Payment Successful!'), findsOneWidget);
    expect(find.text('Paid by'), findsOneWidget);
    expect(find.text('QRIS'), findsOneWidget);
  });

  testWidgets('LITE plan shows STANDARD & PRO locked badges in More',
      (tester) async {
    tester.view.physicalSize = const Size(402, 874);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final store = ElyraStore()
      ..setPlan(ElyraPlan.lite)
      ..setMode(AppMode.owner);
    await tester.pumpWidget(ElyraPosApp(store: store));
    await tester.pumpAndSettle();

    await tester.tap(find.text('More'));
    await tester.pumpAndSettle();
    expect(find.text('PRO'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('STANDARD'), 200);
    expect(find.text('STANDARD'), findsOneWidget);
  });
}
