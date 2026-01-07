import 'package:flutter/material.dart';
import '../models/order.dart';
import '../models/cart_item.dart';

class OrderProvider with ChangeNotifier {
  List<Order> _orders = [];

  List<Order> get orders {
    return [..._orders];
  }

  // 1. Thêm đơn hàng mới
  void addOrder(List<CartItem> cartProducts, double total, String address) {
    _orders.insert(
      0,
      Order(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        userId: 'user_1',
        items: cartProducts,
        totalAmount: total,
        status: 'pending', // Mặc định là Chờ xác nhận
        createdAt: DateTime.now(),
        shippingAddress: address,
      ),
    );
    notifyListeners();
  }

  // 2. Hủy đơn hàng (Fix lỗi thiếu hàm này)
  void cancelOrder(String id) {
    final index = _orders.indexWhere((ord) => ord.id == id);
    if (index >= 0) {
      final old = _orders[index];
      _orders[index] = Order(
        id: old.id, userId: old.userId, items: old.items,
        totalAmount: old.totalAmount,
        status: 'cancelled', // Đổi sang đã hủy
        createdAt: old.createdAt, shippingAddress: old.shippingAddress,
      );
      notifyListeners();
    }
  }

  // 3. Hoàn thành đơn hàng (Đã nhận hàng)
  void completeOrder(String id) {
    final index = _orders.indexWhere((ord) => ord.id == id);
    if (index >= 0) {
      final old = _orders[index];
      _orders[index] = Order(
        id: old.id, userId: old.userId, items: old.items,
        totalAmount: old.totalAmount,
        status: 'delivered', // Đổi sang đã giao
        createdAt: old.createdAt, shippingAddress: old.shippingAddress,
      );
      notifyListeners();
    }
  }
}