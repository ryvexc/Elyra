import 'package:flutter/material.dart';

enum AppMode { splash, auth, owner, staff }

enum PaymentMethod { cash, qris, debitCard }

extension PaymentMethodMeta on PaymentMethod {
  String get label => switch (this) {
        PaymentMethod.cash => 'Cash',
        PaymentMethod.qris => 'QRIS',
        PaymentMethod.debitCard => 'Debit / Card',
      };

  String get shortTag => switch (this) {
        PaymentMethod.cash => 'Rp',
        PaymentMethod.qris => 'QR',
        PaymentMethod.debitCard => 'EDC',
      };

  String get checkoutHint => switch (this) {
        PaymentMethod.cash => 'Drawer kick',
        PaymentMethod.qris => 'Opens QRIS Payment screen',
        PaymentMethod.debitCard => 'Opens EDC Confirm screen',
      };
}

class Outlet {
  final String id;
  final String name;
  final String address;
  final int counters;
  final int tables;
  final int todayRevenue;
  final int todayOrders;
  final bool isOpen;

  const Outlet({
    required this.id,
    required this.name,
    required this.address,
    required this.counters,
    required this.tables,
    required this.todayRevenue,
    required this.todayOrders,
    this.isOpen = true,
  });

  Outlet copyWith({
    String? name,
    String? address,
    int? counters,
    int? tables,
    int? todayRevenue,
    int? todayOrders,
    bool? isOpen,
  }) =>
      Outlet(
        id: id,
        name: name ?? this.name,
        address: address ?? this.address,
        counters: counters ?? this.counters,
        tables: tables ?? this.tables,
        todayRevenue: todayRevenue ?? this.todayRevenue,
        todayOrders: todayOrders ?? this.todayOrders,
        isOpen: isOpen ?? this.isOpen,
      );
}

class Ingredient {
  final String id;
  final String name;
  final String unit;
  final double stock;
  final double minStock;
  final int costPerUnit;

  const Ingredient({
    required this.id,
    required this.name,
    required this.unit,
    required this.stock,
    required this.minStock,
    required this.costPerUnit,
  });

  bool get isLow => stock <= minStock;

  Ingredient copyWith({
    String? name,
    String? unit,
    double? stock,
    double? minStock,
    int? costPerUnit,
  }) =>
      Ingredient(
        id: id,
        name: name ?? this.name,
        unit: unit ?? this.unit,
        stock: stock ?? this.stock,
        minStock: minStock ?? this.minStock,
        costPerUnit: costPerUnit ?? this.costPerUnit,
      );
}

class RecipeItem {
  final String ingredientId;
  final double quantity;

  const RecipeItem({required this.ingredientId, required this.quantity});
}

class Product {
  final String id;
  final String sku;
  final String name;
  final String category;
  final int price;
  final int stock;
  final String noteHint;
  final Color tintColor;
  final Color iconColor;
  final IconData icon;
  final List<RecipeItem> recipe;

  const Product({
    required this.id,
    required this.sku,
    required this.name,
    required this.category,
    required this.price,
    required this.stock,
    required this.noteHint,
    required this.tintColor,
    required this.iconColor,
    required this.icon,
    this.recipe = const [],
  });

  bool get isLow => stock <= 5;

  Product copyWith({
    String? sku,
    String? name,
    String? category,
    int? price,
    int? stock,
    String? noteHint,
    List<RecipeItem>? recipe,
  }) =>
      Product(
        id: id,
        sku: sku ?? this.sku,
        name: name ?? this.name,
        category: category ?? this.category,
        price: price ?? this.price,
        stock: stock ?? this.stock,
        noteHint: noteHint ?? this.noteHint,
        tintColor: tintColor,
        iconColor: iconColor,
        icon: icon,
        recipe: recipe ?? this.recipe,
      );
}

class CartItem {
  final Product product;
  final int quantity;
  final String note;

  const CartItem({
    required this.product,
    required this.quantity,
    this.note = '',
  });

  int get lineTotal => product.price * quantity;

  CartItem copyWith({int? quantity, String? note}) => CartItem(
        product: product,
        quantity: quantity ?? this.quantity,
        note: note ?? this.note,
      );
}

class StaffMember {
  final String id;
  final String name;
  final String role;
  final String outletId;
  final String pin;
  final String shiftLabel;
  final bool active;
  final String? clockInTime;
  final bool hasPhoto;

  const StaffMember({
    required this.id,
    required this.name,
    required this.role,
    required this.outletId,
    required this.pin,
    required this.shiftLabel,
    this.active = true,
    this.clockInTime,
    this.hasPhoto = false,
  });

  bool get isClockedIn => clockInTime != null;

  StaffMember copyWith({
    String? name,
    String? role,
    String? outletId,
    String? pin,
    String? shiftLabel,
    bool? active,
    String? clockInTime,
    bool? hasPhoto,
    bool clearClockIn = false,
  }) =>
      StaffMember(
        id: id,
        name: name ?? this.name,
        role: role ?? this.role,
        outletId: outletId ?? this.outletId,
        pin: pin ?? this.pin,
        shiftLabel: shiftLabel ?? this.shiftLabel,
        active: active ?? this.active,
        clockInTime: clearClockIn ? null : (clockInTime ?? this.clockInTime),
        hasPhoto: clearClockIn ? false : (hasPhoto ?? this.hasPhoto),
      );
}

class AttendanceLog {
  final String id;
  final String staffName;
  final String role;
  final String outletName;
  final String dateLabel;
  final String clockIn;
  final String? clockOut;
  final String status;

  const AttendanceLog({
    required this.id,
    required this.staffName,
    required this.role,
    required this.outletName,
    required this.dateLabel,
    required this.clockIn,
    this.clockOut,
    required this.status,
  });
}

enum OrderStatus { completed, preparing, refunded }

class PosOrder {
  final String id;
  final String outletId;
  final String tableLabel;
  final String cashierName;
  final String customerName;
  final String timeLabel;
  final PaymentMethod method;
  final OrderStatus status;
  final List<String> itemSummaries;
  final int subtotal;
  final int taxAndService;
  final int total;
  final int? cashReceived;

  const PosOrder({
    required this.id,
    required this.outletId,
    required this.tableLabel,
    required this.cashierName,
    required this.customerName,
    required this.timeLabel,
    required this.method,
    required this.status,
    required this.itemSummaries,
    required this.subtotal,
    required this.taxAndService,
    required this.total,
    this.cashReceived,
  });

  int get changeDue =>
      cashReceived == null ? 0 : (cashReceived! - total).clamp(0, 999999999);
}

class SubscriptionInvoice {
  final String id;
  final String dateLabel;
  final String planName;
  final int amount;
  final String method;
  final String status;
  final String period;

  const SubscriptionInvoice({
    required this.id,
    required this.dateLabel,
    required this.planName,
    required this.amount,
    required this.method,
    required this.status,
    required this.period,
  });
}

class TaxRule {
  final String id;
  final String name;
  final String description;
  final double ratePercent;
  final bool enabled;

  const TaxRule({
    required this.id,
    required this.name,
    required this.description,
    required this.ratePercent,
    required this.enabled,
  });

  TaxRule copyWith({bool? enabled, double? ratePercent}) => TaxRule(
        id: id,
        name: name,
        description: description,
        ratePercent: ratePercent ?? this.ratePercent,
        enabled: enabled ?? this.enabled,
      );
}

class DeviceInfo {
  final String id;
  final String name;
  final String type;
  final String connection;
  final bool connected;

  const DeviceInfo({
    required this.id,
    required this.name,
    required this.type,
    required this.connection,
    required this.connected,
  });

  DeviceInfo copyWith({bool? connected}) => DeviceInfo(
        id: id,
        name: name,
        type: type,
        connection: connection,
        connected: connected ?? this.connected,
      );
}

class StoreNotification {
  final String id;
  final String title;
  final String body;
  final String time;
  final bool unread;
  final bool isAlert;

  const StoreNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.time,
    this.unread = false,
    this.isAlert = false,
  });
}

class LastCompletedSale {
  final PosOrder order;
  final int cashReceived;
  final String edcTerminal;
  final String edcApproval;

  const LastCompletedSale({
    required this.order,
    this.cashReceived = 0,
    this.edcTerminal = 'Main Counter · BCA',
    this.edcApproval = '•••• 4821 · #094821',
  });
}
