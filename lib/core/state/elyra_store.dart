import 'package:flutter/material.dart';
import '../theme/elyra_plan.dart';
import '../theme/elyra_tokens.dart';
import 'elyra_models.dart';

class ElyraStore extends ChangeNotifier {
  ElyraStore() {
    _seedInitialCart();
  }

  // App state
  AppMode mode = AppMode.splash;
  ElyraPlan plan = ElyraPlan.standard;
  String language = 'EN';
  bool salesHidden = false;
  bool shiftOpened = true;
  int openingFloat = 500000;
  int orderSeq = 1043;

  // Owner identity
  String ownerName = 'Arif Kurniawan';
  String ownerEmail = 'ryvexc@gmail.com';
  String storeBrand = 'Elyra Coffee';

  // Selections
  String selectedOutletId = 'out-1';
  String selectedCashierId = 'stf-1';
  String customerNameDraft = '';
  PaymentMethod selectedMethod = PaymentMethod.cash;
  int cashReceived = 100000;
  bool qrisEnabled = true;
  bool cardEnabled = true;
  bool cashEnabled = true;
  String qrisMerchantName = 'ELYRA COFFEE · MAIN OUTLET';
  String qrisNmid = 'ID1025394810293';
  String edcBank = 'BCA';
  String edcTerminalName = 'Main Counter · BCA';
  String edcMid = '000849201948';
  String edcLastApproval = '#094821';
  bool autoCloudBackup = true;
  bool requirePinToVoid = true;

  LastCompletedSale? lastSale;

  // Data collections
  final List<Outlet> outlets = [
    const Outlet(
      id: 'out-1',
      name: 'Main Outlet · Senopati',
      address: 'Jl. Senopati No. 48, Jakarta Selatan',
      counters: 2,
      tables: 14,
      todayRevenue: 1820000,
      todayOrders: 48,
    ),
    const Outlet(
      id: 'out-2',
      name: 'Kemang Pop-Up Booth',
      address: 'Jl. Kemang Raya No. 12, Jakarta Selatan',
      counters: 1,
      tables: 6,
      todayRevenue: 630000,
      todayOrders: 20,
    ),
  ];

  final List<Ingredient> ingredients = [
    const Ingredient(
      id: 'ing-1',
      name: 'Arabica House Beans',
      unit: 'g',
      stock: 420,
      minStock: 1000,
      costPerUnit: 290,
    ),
    const Ingredient(
      id: 'ing-2',
      name: 'Oat Milk Barista',
      unit: 'ml',
      stock: 1200,
      minStock: 2000,
      costPerUnit: 45,
    ),
    const Ingredient(
      id: 'ing-3',
      name: 'Vanilla Syrup',
      unit: 'ml',
      stock: 350,
      minStock: 500,
      costPerUnit: 110,
    ),
    const Ingredient(
      id: 'ing-4',
      name: 'Uji Matcha Powder',
      unit: 'g',
      stock: 640,
      minStock: 200,
      costPerUnit: 780,
    ),
    const Ingredient(
      id: 'ing-5',
      name: 'Butter Croissant Dough',
      unit: 'pcs',
      stock: 14,
      minStock: 8,
      costPerUnit: 11000,
    ),
  ];

  final List<Product> products = [
    const Product(
      id: 'prd-1',
      sku: 'SKU-012',
      name: 'Iced Oat Latte',
      category: 'Coffee',
      price: 32000,
      stock: 4,
      noteHint: 'Less sugar',
      tintColor: ElyraColors.amberSoft,
      iconColor: ElyraColors.amberText,
      icon: Icons.local_cafe_rounded,
      recipe: [
        RecipeItem(ingredientId: 'ing-1', quantity: 18),
        RecipeItem(ingredientId: 'ing-2', quantity: 180),
      ],
    ),
    const Product(
      id: 'prd-2',
      sku: 'SKU-001',
      name: 'Arabica Espresso',
      category: 'Coffee',
      price: 22000,
      stock: 38,
      noteHint: 'Single shot',
      tintColor: ElyraColors.plumSoft,
      iconColor: ElyraColors.plum,
      icon: Icons.coffee_rounded,
      recipe: [RecipeItem(ingredientId: 'ing-1', quantity: 18)],
    ),
    const Product(
      id: 'prd-3',
      sku: 'SKU-019',
      name: 'Matcha Cream Frappe',
      category: 'Non-Coffee',
      price: 35000,
      stock: 19,
      noteHint: 'Regular ice',
      tintColor: ElyraColors.tealSoft,
      iconColor: ElyraColors.tealText,
      icon: Icons.icecream_rounded,
      recipe: [
        RecipeItem(ingredientId: 'ing-4', quantity: 12),
        RecipeItem(ingredientId: 'ing-2', quantity: 150),
      ],
    ),
    const Product(
      id: 'prd-4',
      sku: 'SKU-027',
      name: 'Butter Croissant',
      category: 'Pastry',
      price: 25000,
      stock: 3,
      noteHint: 'Warmed',
      tintColor: ElyraColors.amberTint,
      iconColor: ElyraColors.amberText,
      icon: Icons.bakery_dining_rounded,
      recipe: [RecipeItem(ingredientId: 'ing-5', quantity: 1)],
    ),
    const Product(
      id: 'prd-5',
      sku: 'SKU-031',
      name: 'Kopi Susu Aren',
      category: 'Coffee',
      price: 28000,
      stock: 26,
      noteHint: 'Normal sweet',
      tintColor: ElyraColors.plumSoft,
      iconColor: ElyraColors.plum,
      icon: Icons.local_drink_rounded,
      recipe: [
        RecipeItem(ingredientId: 'ing-1', quantity: 18),
        RecipeItem(ingredientId: 'ing-3', quantity: 20),
      ],
    ),
    const Product(
      id: 'prd-6',
      sku: 'SKU-044',
      name: 'Cold Brew Tonic',
      category: 'Coffee',
      price: 30000,
      stock: 15,
      noteHint: 'Orange peel',
      tintColor: ElyraColors.tealSoft,
      iconColor: ElyraColors.tealText,
      icon: Icons.wine_bar_rounded,
      recipe: [RecipeItem(ingredientId: 'ing-1', quantity: 22)],
    ),
  ];

  final List<StaffMember> staffList = [
    const StaffMember(
      id: 'stf-1',
      name: 'Dimas Pratama',
      role: 'Cashier',
      outletId: 'out-1',
      pin: '123456',
      shiftLabel: 'Shift #05',
      clockInTime: '07:54 AM',
      hasPhoto: true,
    ),
    const StaffMember(
      id: 'stf-2',
      name: 'Nadia Rahma',
      role: 'Barista',
      outletId: 'out-1',
      pin: '223344',
      shiftLabel: 'Shift #05',
      clockInTime: '08:02 AM',
      hasPhoto: true,
    ),
    const StaffMember(
      id: 'stf-3',
      name: 'Arif Kurniawan',
      role: 'Store Manager',
      outletId: 'out-1',
      pin: '998877',
      shiftLabel: 'Shift #05',
    ),
    const StaffMember(
      id: 'stf-4',
      name: 'Sari Amelia',
      role: 'Cashier',
      outletId: 'out-2',
      pin: '445566',
      shiftLabel: 'Shift #02',
      clockInTime: '09:00 AM',
      hasPhoto: true,
    ),
    const StaffMember(
      id: 'stf-5',
      name: 'Raka Wijaya',
      role: 'Barista',
      outletId: 'out-2',
      pin: '556677',
      shiftLabel: 'Shift #02',
    ),
  ];

  final List<AttendanceLog> attendanceLogs = [
    const AttendanceLog(
      id: 'att-1',
      staffName: 'Dimas Pratama',
      role: 'Cashier',
      outletName: 'Main Outlet',
      dateLabel: '27 Dec 2026',
      clockIn: '07:54 AM',
      status: 'On Time',
    ),
    const AttendanceLog(
      id: 'att-2',
      staffName: 'Nadia Rahma',
      role: 'Barista',
      outletName: 'Main Outlet',
      dateLabel: '27 Dec 2026',
      clockIn: '08:02 AM',
      status: 'On Time',
    ),
    const AttendanceLog(
      id: 'att-3',
      staffName: 'Sari Amelia',
      role: 'Cashier',
      outletName: 'Kemang Booth',
      dateLabel: '26 Dec 2026',
      clockIn: '08:58 AM',
      clockOut: '05:06 PM',
      status: 'Completed',
    ),
    const AttendanceLog(
      id: 'att-4',
      staffName: 'Dimas Pratama',
      role: 'Cashier',
      outletName: 'Main Outlet',
      dateLabel: '26 Dec 2026',
      clockIn: '07:51 AM',
      clockOut: '04:02 PM',
      status: 'Completed',
    ),
  ];

  final List<PosOrder> orders = [
    const PosOrder(
      id: 'EL-2041',
      outletId: 'out-1',
      tableLabel: 'Table 02',
      cashierName: 'Dimas Pratama',
      customerName: 'Rina Kusuma',
      timeLabel: '07:38 AM',
      method: PaymentMethod.qris,
      status: OrderStatus.completed,
      itemSummaries: ['2× Iced Oat Latte', '1× Butter Croissant'],
      subtotal: 89000,
      taxAndService: 13120,
      total: 102120,
    ),
    const PosOrder(
      id: 'EL-2040',
      outletId: 'out-2',
      tableLabel: 'Takeaway',
      cashierName: 'Sari Amelia',
      customerName: 'Walk-in Guest',
      timeLabel: '07:24 AM',
      method: PaymentMethod.cash,
      status: OrderStatus.preparing,
      itemSummaries: ['2× Kopi Susu Aren'],
      subtotal: 56000,
      taxAndService: 0,
      total: 56000,
      cashReceived: 100000,
    ),
    const PosOrder(
      id: 'EL-2039',
      outletId: 'out-1',
      tableLabel: 'Table 06',
      cashierName: 'Nadia Rahma',
      customerName: 'Budi Santoso',
      timeLabel: '07:10 AM',
      method: PaymentMethod.debitCard,
      status: OrderStatus.completed,
      itemSummaries: ['3× Matcha Cream Frappe', '1× Butter Croissant'],
      subtotal: 130000,
      taxAndService: 18000,
      total: 148000,
    ),
    const PosOrder(
      id: 'EL-2038',
      outletId: 'out-1',
      tableLabel: 'Takeaway',
      cashierName: 'Dimas Pratama',
      customerName: 'Walk-in Guest',
      timeLabel: '06:55 AM',
      method: PaymentMethod.qris,
      status: OrderStatus.completed,
      itemSummaries: ['1× Arabica Espresso', '1× Iced Oat Latte'],
      subtotal: 54000,
      taxAndService: 0,
      total: 54000,
    ),
  ];

  final List<SubscriptionInvoice> invoices = [
    const SubscriptionInvoice(
      id: 'INV-2026-12',
      dateLabel: '01 Dec 2026',
      planName: 'Elyra Standard',
      amount: 25000,
      method: 'QRIS Auto-pay ·••• 8842',
      status: 'Paid',
      period: '01 Dec – 31 Dec 2026',
    ),
    const SubscriptionInvoice(
      id: 'INV-2026-11',
      dateLabel: '01 Nov 2026',
      planName: 'Elyra Standard',
      amount: 25000,
      method: 'QRIS Auto-pay ·••• 8842',
      status: 'Paid',
      period: '01 Nov – 30 Nov 2026',
    ),
    const SubscriptionInvoice(
      id: 'INV-2026-10',
      dateLabel: '01 Oct 2026',
      planName: 'Elyra Standard',
      amount: 25000,
      method: 'BCA Virtual Account',
      status: 'Paid',
      period: '01 Oct – 31 Oct 2026',
    ),
  ];

  final List<TaxRule> taxRules = [
    const TaxRule(
      id: 'tax-1',
      name: 'PPN / Sales Tax',
      description: 'Applied on dine-in & takeaway subtotal',
      ratePercent: 10,
      enabled: false,
    ),
    const TaxRule(
      id: 'tax-2',
      name: 'Service Charge',
      description: 'Fixed dine-in service fee',
      ratePercent: 3.4,
      enabled: true,
    ),
    const TaxRule(
      id: 'tax-3',
      name: 'Morning Brew Promo',
      description: '10% off pastries before 10:00 AM',
      ratePercent: 10,
      enabled: true,
    ),
  ];

  final List<DeviceInfo> devices = [
    const DeviceInfo(
      id: 'dev-1',
      name: 'Epson TM-T82X Receipt Printer',
      type: 'Thermal Printer · 80mm',
      connection: 'LAN · 192.168.1.44',
      connected: true,
    ),
    const DeviceInfo(
      id: 'dev-2',
      name: 'Barista Kitchen Ticket Printer',
      type: 'Thermal Printer · 58mm',
      connection: 'Bluetooth · Paired',
      connected: true,
    ),
    const DeviceInfo(
      id: 'dev-3',
      name: 'Honeywell 2D Barcode Scanner',
      type: 'Scanner',
      connection: 'USB HID',
      connected: false,
    ),
    const DeviceInfo(
      id: 'dev-4',
      name: 'Cash Drawer RJ-11',
      type: 'Drawer Kick',
      connection: 'Via TM-T82X',
      connected: true,
    ),
  ];

  final List<StoreNotification> notifications = [
    const StoreNotification(
      id: 'ntf-1',
      title: 'Low stock alert · 3 items',
      body: 'Arabica Beans, Oat Milk & Butter Croissant are below par.',
      time: '12m ago',
      unread: true,
      isAlert: true,
    ),
    const StoreNotification(
      id: 'ntf-2',
      title: 'QRIS settlement received',
      body: 'Rp 1.482.000 settled to BCA •••• 8842 for 26 Dec.',
      time: '1h ago',
      unread: true,
    ),
    const StoreNotification(
      id: 'ntf-3',
      title: 'Dimas Pratama clocked in',
      body: 'Main Outlet · Shift #05 photo verified at 07:54 AM.',
      time: '2h ago',
    ),
  ];

  final List<CartItem> cart = [];

  void _seedInitialCart() {
    cart
      ..clear()
      ..add(CartItem(product: products[0], quantity: 2, note: 'Less sugar'))
      ..add(CartItem(product: products[3], quantity: 1, note: 'Warmed'));
  }

  // Computed getters
  Outlet get currentOutlet => outlets.firstWhere(
        (o) => o.id == selectedOutletId,
        orElse: () => outlets.first,
      );

  StaffMember get currentCashier => staffList.firstWhere(
        (s) => s.id == selectedCashierId,
        orElse: () => staffList.first,
      );

  List<StaffMember> get currentOutletStaff =>
      staffList.where((s) => s.outletId == selectedOutletId).toList();

  int get lowProductCount => products.where((p) => p.isLow).length;
  int get lowIngredientCount => ingredients.where((i) => i.isLow).length;
  int get unreadNotificationCount =>
      notifications.where((n) => n.unread).length;

  int get totalTodayRevenue =>
      plan.supportsMultiOutlet
          ? outlets.fold(0, (s, o) => s + o.todayRevenue)
          : outlets.first.todayRevenue;

  int get totalTodayOrders =>
      plan.supportsMultiOutlet
          ? outlets.fold(0, (s, o) => s + o.todayOrders)
          : outlets.first.todayOrders;

  int get cartItemCount => cart.fold(0, (sum, i) => sum + i.quantity);
  int get cartSubtotal => cart.fold(0, (sum, i) => sum + i.lineTotal);
  int get cartTaxAndService {
    if (cart.isEmpty) return 0;
    // Matches FigCraft checkout preview cleanly: Rp 89.000 -> Rp 3.000 (3.4% rounded to 1.000)
    final serviceEnabled = taxRules.any((r) => r.id == 'tax-2' && r.enabled);
    final ppnEnabled = taxRules.any((r) => r.id == 'tax-1' && r.enabled);
    var tax = 0.0;
    if (serviceEnabled) tax += cartSubtotal * 0.0337;
    if (ppnEnabled) tax += cartSubtotal * 0.10;
    if (tax == 0) return 0;
    return (tax / 1000).round() * 1000;
  }

  int get cartTotal => cartSubtotal + cartTaxAndService;
  int get cashChangeDue =>
      (cashReceived - cartTotal).clamp(0, 999999999);

  String get currentOrderCode => '#ELY-$orderSeq';

  // Navigation & global actions
  void setMode(AppMode next) {
    mode = next;
    notifyListeners();
  }

  void setPlan(ElyraPlan next) {
    plan = next;
    if (!next.supportsMultiOutlet) {
      selectedOutletId = outlets.first.id;
    }
    notifyListeners();
  }

  void setLanguage(String lang) {
    language = lang;
    notifyListeners();
  }

  void toggleSalesHidden() {
    salesHidden = !salesHidden;
    notifyListeners();
  }

  void selectOutlet(String outletId) {
    selectedOutletId = outletId;
    final matchingStaff =
        staffList.where((s) => s.outletId == outletId).toList();
    if (matchingStaff.isNotEmpty) {
      selectedCashierId = matchingStaff.first.id;
    }
    notifyListeners();
  }

  void openShift(int floatAmount) {
    openingFloat = floatAmount;
    shiftOpened = true;
    notifyListeners();
  }

  void closeShift() {
    shiftOpened = false;
    notifyListeners();
  }

  // Cart & checkout actions
  int qtyInCart(String productId) {
    final idx = cart.indexWhere((c) => c.product.id == productId);
    return idx == -1 ? 0 : cart[idx].quantity;
  }

  void addToCart(Product product) {
    final idx = cart.indexWhere((c) => c.product.id == product.id);
    if (idx == -1) {
      cart.add(CartItem(product: product, quantity: 1, note: product.noteHint));
    } else {
      cart[idx] = cart[idx].copyWith(quantity: cart[idx].quantity + 1);
    }
    if (cashReceived < cartTotal) {
      cashReceived = ((cartTotal + 49999) ~/ 50000) * 50000;
    }
    notifyListeners();
  }

  void decrementCart(String productId) {
    final idx = cart.indexWhere((c) => c.product.id == productId);
    if (idx == -1) return;
    final nextQty = cart[idx].quantity - 1;
    if (nextQty <= 0) {
      cart.removeAt(idx);
    } else {
      cart[idx] = cart[idx].copyWith(quantity: nextQty);
    }
    notifyListeners();
  }

  void clearCart() {
    cart.clear();
    notifyListeners();
  }

  void setCashier(String staffId) {
    selectedCashierId = staffId;
    notifyListeners();
  }

  void setCustomerNameDraft(String value) {
    customerNameDraft = value;
  }

  void setPaymentMethod(PaymentMethod method) {
    selectedMethod = method;
    notifyListeners();
  }

  void setCashReceived(int amount) {
    cashReceived = amount;
    notifyListeners();
  }

  LastCompletedSale completeSale() {
    final now = TimeOfDay.now();
    final hh = now.hour.toString().padLeft(2, '0');
    final mm = now.minute.toString().padLeft(2, '0');
    final order = PosOrder(
      id: 'ELY-$orderSeq',
      outletId: selectedOutletId,
      tableLabel: 'Table 04',
      cashierName: currentCashier.name,
      customerName: customerNameDraft.trim().isEmpty
          ? 'Walk-in Guest'
          : customerNameDraft.trim(),
      timeLabel: '$hh:$mm',
      method: selectedMethod,
      status: OrderStatus.completed,
      itemSummaries:
          cart.map((c) => '${c.quantity}× ${c.product.name}').toList(),
      subtotal: cartSubtotal,
      taxAndService: cartTaxAndService,
      total: cartTotal,
      cashReceived: selectedMethod == PaymentMethod.cash ? cashReceived : null,
    );
    orders.insert(0, order);
    final sale = LastCompletedSale(
      order: order,
      cashReceived: cashReceived,
      edcTerminal: edcTerminalName,
      edcApproval: '•••• 4821 · $edcLastApproval',
    );
    lastSale = sale;
    orderSeq += 1;
    customerNameDraft = '';
    cart.clear();
    notifyListeners();
    return sale;
  }

  void resetSampleCart() {
    _seedInitialCart();
    cashReceived = 100000;
    selectedMethod = PaymentMethod.cash;
    notifyListeners();
  }

  // CRUD: Outlets
  void updateOutlet(String id, {required String name, required String address}) {
    final idx = outlets.indexWhere((o) => o.id == id);
    if (idx != -1) {
      outlets[idx] = outlets[idx].copyWith(name: name, address: address);
      notifyListeners();
    }
  }

  void deleteOutlet(String id) {
    if (outlets.length <= 1) return;
    outlets.removeWhere((o) => o.id == id);
    if (selectedOutletId == id && outlets.isNotEmpty) {
      selectedOutletId = outlets.first.id;
    }
    notifyListeners();
  }

  // CRUD: Products
  void saveProduct(Product product, {required bool isNew}) {
    if (isNew) {
      products.insert(0, product);
    } else {
      final idx = products.indexWhere((p) => p.id == product.id);
      if (idx != -1) products[idx] = product;
    }
    notifyListeners();
  }

  void deleteProduct(String id) {
    products.removeWhere((p) => p.id == id);
    cart.removeWhere((c) => c.product.id == id);
    notifyListeners();
  }

  // CRUD: Ingredients
  void saveIngredient(Ingredient ing, {required bool isNew}) {
    if (isNew) {
      ingredients.insert(0, ing);
    } else {
      final idx = ingredients.indexWhere((i) => i.id == ing.id);
      if (idx != -1) ingredients[idx] = ing;
    }
    notifyListeners();
  }

  void deleteIngredient(String id) {
    ingredients.removeWhere((i) => i.id == id);
    notifyListeners();
  }

  // CRUD: Staff
  void saveStaff(StaffMember member, {required bool isNew}) {
    if (isNew) {
      staffList.add(member);
    } else {
      final idx = staffList.indexWhere((s) => s.id == member.id);
      if (idx != -1) staffList[idx] = member;
    }
    notifyListeners();
  }

  void deleteStaff(String id) {
    staffList.removeWhere((s) => s.id == id);
    notifyListeners();
  }

  // Attendance
  void clockInStaff(String staffId) {
    final idx = staffList.indexWhere((s) => s.id == staffId);
    if (idx == -1) return;
    final now = TimeOfDay.now();
    final hour12 = now.hourOfPeriod == 0 ? 12 : now.hourOfPeriod;
    final suffix = now.period == DayPeriod.am ? 'AM' : 'PM';
    final stamp =
        '${hour12.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')} $suffix';
    staffList[idx] = staffList[idx].copyWith(
      clockInTime: stamp,
      hasPhoto: true,
    );
    attendanceLogs.insert(
      0,
      AttendanceLog(
        id: 'att-${DateTime.now().millisecondsSinceEpoch}',
        staffName: staffList[idx].name,
        role: staffList[idx].role,
        outletName: currentOutlet.name.split('·').first.trim(),
        dateLabel: '27 Dec 2026',
        clockIn: stamp,
        status: 'On Time',
      ),
    );
    notifyListeners();
  }

  // Settings & devices
  void togglePaymentMethod(PaymentMethod method, bool enabled) {
    switch (method) {
      case PaymentMethod.cash:
        cashEnabled = enabled;
      case PaymentMethod.qris:
        qrisEnabled = enabled;
      case PaymentMethod.debitCard:
        cardEnabled = enabled;
    }
    notifyListeners();
  }

  void updateQrisSetup(String merchant, String nmid) {
    qrisMerchantName = merchant;
    qrisNmid = nmid;
    notifyListeners();
  }

  void updateCardSetup(String bank, String terminal, String mid) {
    edcBank = bank;
    edcTerminalName = terminal;
    edcMid = mid;
    notifyListeners();
  }

  void toggleTaxRule(String id, bool enabled) {
    final idx = taxRules.indexWhere((t) => t.id == id);
    if (idx != -1) {
      taxRules[idx] = taxRules[idx].copyWith(enabled: enabled);
      notifyListeners();
    }
  }

  void toggleDevice(String id) {
    final idx = devices.indexWhere((d) => d.id == id);
    if (idx != -1) {
      devices[idx] =
          devices[idx].copyWith(connected: !devices[idx].connected);
      notifyListeners();
    }
  }

  void toggleCloudBackup(bool value) {
    autoCloudBackup = value;
    notifyListeners();
  }

  void toggleRequirePin(bool value) {
    requirePinToVoid = value;
    notifyListeners();
  }

  void markAllNotificationsRead() {
    for (var i = 0; i < notifications.length; i++) {
      final n = notifications[i];
      notifications[i] = StoreNotification(
        id: n.id,
        title: n.title,
        body: n.body,
        time: n.time,
        isAlert: n.isAlert,
      );
    }
    notifyListeners();
  }

  void updateOrderStatus(String orderId, OrderStatus next) {
    final idx = orders.indexWhere((o) => o.id == orderId);
    if (idx == -1) return;
    final o = orders[idx];
    orders[idx] = PosOrder(
      id: o.id,
      outletId: o.outletId,
      tableLabel: o.tableLabel,
      cashierName: o.cashierName,
      customerName: o.customerName,
      timeLabel: o.timeLabel,
      method: o.method,
      status: next,
      itemSummaries: o.itemSummaries,
      subtotal: o.subtotal,
      taxAndService: o.taxAndService,
      total: o.total,
      cashReceived: o.cashReceived,
    );
    notifyListeners();
  }
}
