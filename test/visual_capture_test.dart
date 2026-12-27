import 'dart:io';
import 'dart:ui' as ui;
import 'package:elyra_pos_v1/app.dart';
import 'package:elyra_pos_v1/core/state/elyra_models.dart';
import 'package:elyra_pos_v1/core/state/elyra_store.dart';
import 'package:elyra_pos_v1/core/theme/elyra_plan.dart';
import 'package:elyra_pos_v1/features/auth/forgot_password_screen.dart';
import 'package:elyra_pos_v1/features/auth/register_screen.dart';
import 'package:elyra_pos_v1/features/owner/home/notifications_screen.dart';
import 'package:elyra_pos_v1/features/owner/more/attendance_admin_screen.dart';
import 'package:elyra_pos_v1/features/owner/more/outlet_detail_screen.dart';
import 'package:elyra_pos_v1/features/owner/more/outlets_screen.dart';
import 'package:elyra_pos_v1/features/owner/more/payment_methods_screen.dart';
import 'package:elyra_pos_v1/features/owner/more/staff_list_screen.dart';
import 'package:elyra_pos_v1/features/owner/more/subscription_history_screen.dart';
import 'package:elyra_pos_v1/features/owner/orders/order_detail_screen.dart';
import 'package:elyra_pos_v1/features/owner/products/ingredients_screen.dart';
import 'package:elyra_pos_v1/features/owner/products/product_form_screen.dart';
import 'package:elyra_pos_v1/features/staff/staff_checkout_screen.dart';
import 'package:elyra_pos_v1/features/staff/staff_confirm_cash_screen.dart';
import 'package:elyra_pos_v1/features/staff/staff_qris_screen.dart';
import 'package:elyra_pos_v1/features/upgrade/upgrade_plan_screen.dart';
import 'package:elyra_pos_v1/shared/widgets/elyra_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

const _outDir =
    '/Users/ryve/Library/Application Support/orca/agy-sessions/e2c8ecca7503461201864aeb1323f00e/brain/6a35d25c-f2bb-4838-a758-722fac9ffb87/scratch/flutter_shots';

Future<void> _loadRealFonts() async {
  final academico = FontLoader('Academico')
    ..addFont(rootBundle.load('assets/fonts/Academico-Regular.otf'))
    ..addFont(rootBundle.load('assets/fonts/Academico-Bold.otf'));
  await academico.load();

  final body = FontLoader('AnthropicSansDisplay')
    ..addFont(
      rootBundle.load('assets/fonts/AnthropicSans-Display-Light-Static.otf'),
    )
    ..addFont(
      rootBundle.load('assets/fonts/AnthropicSans-Display-Regular-Static.otf'),
    )
    ..addFont(
      rootBundle.load('assets/fonts/AnthropicSans-Display-Medium-Static.otf'),
    )
    ..addFont(
      rootBundle.load('assets/fonts/AnthropicSans-Display-Semibold-Static.otf'),
    )
    ..addFont(
      rootBundle.load('assets/fonts/AnthropicSans-Display-Bold-Static.otf'),
    )
    ..addFont(
      rootBundle
          .load('assets/fonts/AnthropicSans-Display-Extrabold-Static.otf'),
    );
  await body.load();
}

Future<void> _saveShot(
  WidgetTester tester,
  GlobalKey key,
  String name, {
  bool settle = true,
}) async {
  if (settle) {
    await tester.pumpAndSettle();
  } else {
    await tester.pump(const Duration(milliseconds: 250));
  }
  await tester.runAsync(() async {
    final boundary =
        key.currentContext!.findRenderObject() as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 2.0);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    final bytes = byteData!.buffer.asUint8List();
    final file = File('$_outDir/$name.png');
    await file.parent.create(recursive: true);
    await file.writeAsBytes(bytes);
    image.dispose();
  });
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final matIconsFile = File(
      '/Users/ryve/Sdks/flutter/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
    );
    if (matIconsFile.existsSync()) {
      final bytes = matIconsFile.readAsBytesSync();
      final iconsLoader = FontLoader('MaterialIcons')
        ..addFont(Future.value(ByteData.sublistView(bytes)));
      await iconsLoader.load();
    }
    await _loadRealFonts();
  });

  testWidgets('Capture key Flutter mobile screens for visual comparison',
      (tester) async {
    tester.view.physicalSize = const Size(402, 874);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final key = GlobalKey();
    final store = ElyraStore()..setMode(AppMode.splash);
    await tester.pumpWidget(
      RepaintBoundary(key: key, child: ElyraPosApp(store: store)),
    );
    await tester.pump(const Duration(milliseconds: 900));
    await tester.runAsync(() async {
      final ctx = key.currentContext!;
      await precacheImage(const AssetImage('assets/images/elyra_std.png'), ctx);
      await precacheImage(const AssetImage('assets/images/elyra_pro.png'), ctx);
      await precacheImage(const AssetImage('assets/images/elyra_lite.png'), ctx);
      await precacheImage(
        const AssetImage('assets/images/qris_elyra_1043.png'),
        ctx,
      );
    });
    await _saveShot(tester, key, '00_splash', settle: false);

    store.setMode(AppMode.auth);
    await _saveShot(tester, key, '01_login');

    // Create Account drawer
    await tester.tap(find.textContaining('Create account', findRichText: true));
    await _saveShot(tester, key, '02_create_account_drawer');
    await tester.tap(find.byIcon(Icons.close_rounded));
    await tester.pumpAndSettle();

    // Preference drawer
    await tester.tap(find.text('EN'));
    await _saveShot(tester, key, '03_preference_drawer');
    await tester.tap(find.text('Sign In Instead'));
    await tester.pumpAndSettle();

    // Staff PIN
    await tester.tap(find.text('Staff PIN'));
    await _saveShot(tester, key, '04_staff_pin');
    await tester.tap(find.text('Use email & password instead'));
    await tester.pumpAndSettle();

    // Forgot Password & Register
    final authNav = tester.state<NavigatorState>(find.byType(Navigator).first);
    authNav.push(MaterialPageRoute(builder: (_) => const ForgotPasswordScreen()));
    await _saveShot(tester, key, '04b_forgot_password');
    authNav.pop();
    await tester.pumpAndSettle();

    authNav.push(MaterialPageRoute(builder: (_) => const RegisterScreen()));
    await _saveShot(tester, key, '04c_register_1');
    await tester.ensureVisible(find.text('Continue to Store Setup'));
    await tester.tap(find.text('Continue to Store Setup'));
    await _saveShot(tester, key, '04d_register_2');
    await tester.ensureVisible(find.text('Next: Set Owner PIN'));
    await tester.tap(find.text('Next: Set Owner PIN'));
    await _saveShot(tester, key, '04e_register_3');
    authNav.pop();
    await tester.pumpAndSettle();

    // Owner Main Tabs
    store.setMode(AppMode.owner);
    await _saveShot(tester, key, '05_home');

    await tester.tap(find.text('Products'));
    await _saveShot(tester, key, '06_products');

    await tester.tap(find.text('Orders'));
    await _saveShot(tester, key, '07_orders');

    await tester.tap(find.text('Reports'));
    await _saveShot(tester, key, '08_reports');

    await tester.tap(find.text('More'));
    await _saveShot(tester, key, '09_more');

    // Owner Sub-pages
    final nav = tester.state<NavigatorState>(find.byType(Navigator).first);
    Future<void> captureRoute(Widget page, String fileName) async {
      nav.push(MaterialPageRoute(builder: (_) => page));
      await _saveShot(tester, key, fileName);
      nav.pop();
      await tester.pumpAndSettle();
    }

    await captureRoute(const NotificationsScreen(), '12_notifications');
    await captureRoute(
      OrderDetailScreen(order: store.orders.first),
      '13_order_detail',
    );
    await captureRoute(const UpgradePlanScreen(), '15_upgrade_plan');
    await captureRoute(const IngredientsScreen(), '16_ingredients');
    await captureRoute(const OutletsScreen(), '17_outlets');
    await captureRoute(const StaffListScreen(), '18_staff_list');
    await captureRoute(const PaymentMethodsScreen(), '19_payment_methods');
    await captureRoute(
      const SubscriptionHistoryScreen(),
      '20_subscription_history',
    );

    // Delete Product drawer
    nav.push(
      MaterialPageRoute(
        builder: (_) => ProductFormScreen(product: store.products.first),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byType(ElyraTrashIcon).first);
    await _saveShot(tester, key, '14_delete_product_drawer');
    nav.pop(); // close drawer
    nav.pop(); // close form
    await tester.pumpAndSettle();

    // Outlet Detail & Delete Outlet drawer
    nav.push(
      MaterialPageRoute(
        builder: (_) => OutletDetailScreen(outlet: store.outlets.first),
      ),
    );
    await _saveShot(tester, key, '25_outlet_detail');
    await tester.ensureVisible(find.text('Delete Outlet'));
    await tester.tap(find.text('Delete Outlet'));
    await _saveShot(tester, key, '26_remove_outlet_drawer');
    nav.pop(); // close drawer
    nav.pop(); // close outlet detail
    await tester.pumpAndSettle();

    // PRO Home / More / Attendance Admin
    store.setPlan(ElyraPlan.pro);
    await tester.pumpAndSettle();
    await captureRoute(const AttendanceAdminScreen(), '21_attendance_admin');
    await tester.tap(find.text('Home'));
    await _saveShot(tester, key, '27_home_pro');
    await tester.tap(find.text('More'));
    await _saveShot(tester, key, '29_more_pro');

    // LITE Home / More
    store.setPlan(ElyraPlan.lite);
    await tester.pumpAndSettle();
    await _saveShot(tester, key, '30_more_lite');
    await tester.tap(find.text('Home'));
    await _saveShot(tester, key, '28_home_lite');

    // Staff POS + Checkout + Confirm Cash + QRIS + Absensi
    store.setMode(AppMode.staff);
    await _saveShot(tester, key, '10_staff_pos');

    await tester.tap(find.text('Absensi'));
    await _saveShot(tester, key, '11_staff_absensi');

    store.setPlan(ElyraPlan.standard);
    await tester.pumpAndSettle();
    final staffNav = tester.state<NavigatorState>(find.byType(Navigator).first);
    staffNav.push(MaterialPageRoute(builder: (_) => const StaffCheckoutScreen()));
    await _saveShot(tester, key, '22_staff_checkout');
    staffNav.pop();
    await tester.pumpAndSettle();

    staffNav.push(
      MaterialPageRoute(builder: (_) => const StaffConfirmCashScreen()),
    );
    await _saveShot(tester, key, '23_staff_confirm_cash');
    staffNav.pop();
    await tester.pumpAndSettle();

    staffNav.push(MaterialPageRoute(builder: (_) => const StaffQrisScreen()));
    await tester.pump(const Duration(milliseconds: 500));
    await _saveShot(tester, key, '24_staff_qris', settle: false);
    staffNav.pop();
    await tester.pumpAndSettle();
  });
}
