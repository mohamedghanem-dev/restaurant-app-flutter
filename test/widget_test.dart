import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:restaurant_app_flutter/data/mock_data.dart';
import 'package:restaurant_app_flutter/main.dart';
import 'package:restaurant_app_flutter/state/app_state.dart';

void main() {
  group('AppState unit tests', () {
    test('adding items, applying promo code, and placing order updates state', () {
      final state = AppState();
      final vendor = MockData.vendors.first;
      final item = vendor.menu.first;

      expect(state.cartItemCount, 0);
      state.addToCart(item, vendor, quantity: 2);
      expect(state.cartItemCount, 2);
      expect(state.cartSubtotal, item.price * 2);

      final applied = state.applyPromoCode('NEZAK20');
      expect(applied, isTrue);
      expect(state.cartDiscount, closeTo(item.price * 2 * 0.2, 0.01));

      final orderCountBefore = state.orders.length;
      final order = state.placeOrder(
        address: 'مصراتة، ليبيا',
        paymentMethod: 'الدفع عند الاستلام',
      );
      expect(order, isNotNull);
      expect(state.orders.length, orderCountBefore + 1);
      expect(state.cartItemCount, 0);
    });

    test('toggling favorite updates favoriteVendors', () {
      final state = AppState();
      const vendorId = 'shawarma_house';
      expect(state.isFavorite(vendorId), isFalse);

      state.toggleFavorite(vendorId);
      expect(state.isFavorite(vendorId), isTrue);

      state.toggleFavorite(vendorId);
      expect(state.isFavorite(vendorId), isFalse);
    });
  });

  group('NezakRestaurantApp widget tests', () {
    testWidgets('renders NEZAK home screen and navigates between tabs', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const NezakRestaurantApp());
      await tester.pumpAndSettle();

      expect(find.text('NEZAK'), findsOneWidget);
      expect(find.text('خدمات النيزك'), findsOneWidget);
      expect(find.text('مطاعم مميزة'), findsOneWidget);
      expect(find.text('الرئيسية'), findsOneWidget);

      await tester.tap(find.text('طلباتي'));
      await tester.pumpAndSettle();
      expect(find.text('طلباتي'), findsWidgets);

      await tester.tap(find.text('حسابي'));
      await tester.pumpAndSettle();
      expect(find.text('رصيد المحفظة'), findsOneWidget);
    });

    testWidgets('opens Transport and Parcels screens from services grid', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const NezakRestaurantApp());
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('النقل'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('النقل'));
      await tester.pumpAndSettle();
      expect(find.text('نقل النيزك'), findsOneWidget);

      Navigator.of(tester.element(find.text('نقل النيزك'))).pop();
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('الأمانات'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('الأمانات'));
      await tester.pumpAndSettle();
      expect(find.text('خدمة الأمانات والطرود'), findsWidgets);
    });
  });
}
