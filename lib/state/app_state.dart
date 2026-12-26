import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/app_models.dart';

class AppState extends ChangeNotifier {
  String _selectedCity = MockData.cities.first;
  String _searchQuery = '';
  int _currentTabIndex = 2; // Default to الرئيسية (center tab in RTL)
  String? _selectedServiceId;
  String _promoCode = '';
  double _walletBalance = 245.50;

  final Set<String> _favoriteVendorIds = {'burger_king', 'pizza_hut'};
  final List<CartItem> _cartItems = [];
  final List<AppNotification> _notifications =
      List<AppNotification>.from(MockData.initialNotifications);
  final List<OrderRecord> _orders = [
    OrderRecord(
      id: 'NZ-4821',
      vendorName: 'برجر كنج',
      vendorImage: 'assets/images/burger_card.jpg',
      items: [
        CartItem(
          menuItem: MockData.vendors[0].menu[0],
          vendorId: MockData.vendors[0].id,
          vendorName: MockData.vendors[0].name,
          quantity: 1,
        ),
      ],
      total: 28.0,
      status: OrderStatus.onTheWay,
      createdAt: DateTime.now().subtract(const Duration(minutes: 18)),
      address: 'مصراتة، شارع طرابلس',
      paymentMethod: 'الدفع عند الاستلام',
    ),
    OrderRecord(
      id: 'NZ-4790',
      vendorName: 'بيتزا هت',
      vendorImage: 'assets/images/pizza_card.jpg',
      items: [
        CartItem(
          menuItem: MockData.vendors[1].menu[0],
          vendorId: MockData.vendors[1].id,
          vendorName: MockData.vendors[1].name,
          quantity: 1,
        ),
      ],
      total: 38.0,
      status: OrderStatus.delivered,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      address: 'مصراتة، وسط المدينة',
      paymentMethod: 'محفظة النيزك',
    ),
  ];

  String get selectedCity => _selectedCity;
  String get searchQuery => _searchQuery;
  int get currentTabIndex => _currentTabIndex;
  String? get selectedServiceId => _selectedServiceId;
  String get promoCode => _promoCode;
  double get walletBalance => _walletBalance;
  Set<String> get favoriteVendorIds => Set.unmodifiable(_favoriteVendorIds);
  List<CartItem> get cartItems => List.unmodifiable(_cartItems);
  List<AppNotification> get notifications => List.unmodifiable(_notifications);
  List<OrderRecord> get orders => List.unmodifiable(_orders);

  int get unreadNotificationCount =>
      _notifications.where((n) => n.isUnread).length;

  int get cartItemCount =>
      _cartItems.fold<int>(0, (sum, item) => sum + item.quantity);

  double get cartSubtotal =>
      _cartItems.fold<double>(0, (sum, item) => sum + item.lineTotal);

  double get cartDiscount =>
      _promoCode.trim().toUpperCase() == 'NEZAK20' ? cartSubtotal * 0.20 : 0.0;

  double get cartDeliveryFee {
    if (_cartItems.isEmpty) return 0.0;
    final vendorId = _cartItems.first.vendorId;
    final vendor = MockData.vendors.firstWhere(
      (v) => v.id == vendorId,
      orElse: () => MockData.vendors.first,
    );
    return vendor.deliveryFee;
  }

  double get cartTotal =>
      (cartSubtotal - cartDiscount + cartDeliveryFee).clamp(0.0, double.infinity);

  List<Vendor> get featuredRestaurants {
    return _filterVendors(
      MockData.vendors
          .where((v) => v.type == VendorType.restaurant && v.isFeatured)
          .toList(),
    );
  }

  List<Vendor> get nearbyStores {
    return _filterVendors(
      MockData.vendors.where((v) => v.type == VendorType.store).toList(),
    );
  }

  List<Vendor> get filteredVendors => _filterVendors(MockData.vendors);

  List<Vendor> get favoriteVendors => MockData.vendors
      .where((v) => _favoriteVendorIds.contains(v.id))
      .toList();

  List<Vendor> _filterVendors(List<Vendor> list) {
    final query = _searchQuery.trim();
    return list.where((v) {
      final matchesQuery = query.isEmpty ||
          v.name.contains(query) ||
          v.category.contains(query) ||
          v.menu.any((m) => m.name.contains(query));
      final matchesService = _selectedServiceId == null ||
          (_selectedServiceId == 'restaurants' &&
              v.type == VendorType.restaurant) ||
          (_selectedServiceId == 'stores' && v.type == VendorType.store);
      return matchesQuery && matchesService;
    }).toList();
  }

  void setCity(String city) {
    _selectedCity = city;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setTabIndex(int index) {
    _currentTabIndex = index;
    notifyListeners();
  }

  void selectServiceFilter(String? serviceId) {
    _selectedServiceId = serviceId;
    notifyListeners();
  }

  bool isFavorite(String vendorId) => _favoriteVendorIds.contains(vendorId);

  void toggleFavorite(String vendorId) {
    if (_favoriteVendorIds.contains(vendorId)) {
      _favoriteVendorIds.remove(vendorId);
    } else {
      _favoriteVendorIds.add(vendorId);
    }
    notifyListeners();
  }

  void addToCart(MenuItem item, Vendor vendor, {int quantity = 1}) {
    final index = _cartItems.indexWhere((c) => c.menuItem.id == item.id);
    if (index >= 0) {
      _cartItems[index] = _cartItems[index].copyWith(
        quantity: _cartItems[index].quantity + quantity,
      );
    } else {
      _cartItems.add(
        CartItem(
          menuItem: item,
          vendorId: vendor.id,
          vendorName: vendor.name,
          quantity: quantity,
        ),
      );
    }
    notifyListeners();
  }

  void updateCartQuantity(String menuItemId, int delta) {
    final index = _cartItems.indexWhere((c) => c.menuItem.id == menuItemId);
    if (index < 0) return;
    final nextQty = _cartItems[index].quantity + delta;
    if (nextQty <= 0) {
      _cartItems.removeAt(index);
    } else {
      _cartItems[index] = _cartItems[index].copyWith(quantity: nextQty);
    }
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    _promoCode = '';
    notifyListeners();
  }

  bool applyPromoCode(String code) {
    final normalized = code.trim().toUpperCase();
    if (normalized == 'NEZAK20') {
      _promoCode = normalized;
      notifyListeners();
      return true;
    }
    return false;
  }

  OrderRecord? placeOrder({
    required String address,
    required String paymentMethod,
  }) {
    if (_cartItems.isEmpty) return null;

    final firstVendorId = _cartItems.first.vendorId;
    final vendor = MockData.vendors.firstWhere(
      (v) => v.id == firstVendorId,
      orElse: () => MockData.vendors.first,
    );

    final totalAmount = cartTotal;
    if (paymentMethod == 'محفظة النيزك' && _walletBalance >= totalAmount) {
      _walletBalance -= totalAmount;
    }

    final newOrder = OrderRecord(
      id: 'NZ-${5000 + _orders.length + 1}',
      vendorName: vendor.name,
      vendorImage: vendor.imageAsset,
      items: List<CartItem>.from(_cartItems),
      total: totalAmount,
      status: OrderStatus.received,
      createdAt: DateTime.now(),
      address: address,
      paymentMethod: paymentMethod,
    );

    _orders.insert(0, newOrder);
    _cartItems.clear();
    _promoCode = '';
    notifyListeners();
    return newOrder;
  }

  void reorder(OrderRecord order) {
    for (final item in order.items) {
      final vendor = MockData.vendors.firstWhere(
        (v) => v.id == item.vendorId,
        orElse: () => MockData.vendors.first,
      );
      addToCart(item.menuItem, vendor, quantity: item.quantity);
    }
  }

  void markAllNotificationsRead() {
    for (var i = 0; i < _notifications.length; i++) {
      _notifications[i] = _notifications[i].copyWith(isUnread: false);
    }
    notifyListeners();
  }
}

class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({
    super.key,
    required AppState state,
    required super.child,
  }) : super(notifier: state);

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'No AppStateScope found in widget tree');
    return scope!.notifier!;
  }
}
