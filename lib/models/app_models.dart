import 'package:flutter/material.dart';

enum VendorType { restaurant, store }

enum OrderStatus { received, preparing, onTheWay, delivered }

class ServiceCategory {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final Color backgroundColor;

  const ServiceCategory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
    required this.backgroundColor,
  });
}

class MenuItem {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageAsset;
  final String category;
  final int calories;
  final bool isPopular;

  const MenuItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageAsset,
    required this.category,
    this.calories = 450,
    this.isPopular = false,
  });
}

class Vendor {
  final String id;
  final String name;
  final String category;
  final VendorType type;
  final double rating;
  final int reviewCount;
  final String deliveryTime;
  final String deliveryFeeText;
  final double deliveryFee;
  final String imageAsset;
  final bool isFeatured;
  final bool isOpen;
  final String address;
  final List<MenuItem> menu;

  const Vendor({
    required this.id,
    required this.name,
    required this.category,
    required this.type,
    required this.rating,
    required this.reviewCount,
    required this.deliveryTime,
    required this.deliveryFeeText,
    required this.deliveryFee,
    required this.imageAsset,
    this.isFeatured = false,
    this.isOpen = true,
    required this.address,
    required this.menu,
  });
}

class CartItem {
  final MenuItem menuItem;
  final String vendorId;
  final String vendorName;
  final int quantity;
  final String notes;

  const CartItem({
    required this.menuItem,
    required this.vendorId,
    required this.vendorName,
    required this.quantity,
    this.notes = '',
  });

  double get lineTotal => menuItem.price * quantity;

  CartItem copyWith({int? quantity, String? notes}) {
    return CartItem(
      menuItem: menuItem,
      vendorId: vendorId,
      vendorName: vendorName,
      quantity: quantity ?? this.quantity,
      notes: notes ?? this.notes,
    );
  }
}

class OrderRecord {
  final String id;
  final String vendorName;
  final String vendorImage;
  final List<CartItem> items;
  final double total;
  final OrderStatus status;
  final DateTime createdAt;
  final String address;
  final String paymentMethod;

  const OrderRecord({
    required this.id,
    required this.vendorName,
    required this.vendorImage,
    required this.items,
    required this.total,
    required this.status,
    required this.createdAt,
    required this.address,
    required this.paymentMethod,
  });
}

class AppNotification {
  final String id;
  final String title;
  final String body;
  final String timeAgo;
  final bool isUnread;
  final IconData icon;

  const AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.timeAgo,
    required this.isUnread,
    required this.icon,
  });

  AppNotification copyWith({bool? isUnread}) {
    return AppNotification(
      id: id,
      title: title,
      body: body,
      timeAgo: timeAgo,
      isUnread: isUnread ?? this.isUnread,
      icon: icon,
    );
  }
}
