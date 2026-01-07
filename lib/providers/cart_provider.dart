import 'package:flutter/material.dart';
import '../models/cart_item.dart';

class CartProvider with ChangeNotifier {
  // Map lưu trữ: Key là ID sách, Value là CartItem
  Map<String, CartItem> _items = {};

  Map<String, CartItem> get items => _items;

  // Lấy tổng số lượng item trong giỏ (để hiện badge số đỏ trên icon giỏ hàng)
  int get itemCount => _items.length;

  // Tính tổng tiền thanh toán
  double get totalAmount {
    var total = 0.0;
    _items.forEach((key, cartItem) {
      total += cartItem.price * cartItem.quantity;
    });
    return total;
  }

  // Thêm vào giỏ
  void addItem(String productId, double price, String title, String imageUrl) {
    if (_items.containsKey(productId)) {
      // Nếu đã có -> tăng số lượng
      _items.update(
        productId,
        (existingCartItem) => CartItem(
          id: existingCartItem.id,
          title: existingCartItem.title,
          price: existingCartItem.price,
          imageUrl: existingCartItem.imageUrl,
          quantity: existingCartItem.quantity + 1,
        ),
      );
    } else {
      // Nếu chưa có -> thêm mới
      _items.putIfAbsent(
        productId,
        () => CartItem(
          id: DateTime.now().toString(),
          title: title,
          price: price,
          imageUrl: imageUrl,
          quantity: 1,
        ),
      );
    }
    notifyListeners(); // Cập nhật UI ngay lập tức
  }

  // Giảm số lượng hoặc xóa
  void removeSingleItem(String productId) {
    if (!_items.containsKey(productId)) return;

    if (_items[productId]!.quantity > 1) {
      _items.update(
        productId,
        (existingCartItem) => CartItem(
          id: existingCartItem.id,
          title: existingCartItem.title,
          price: existingCartItem.price,
          imageUrl: existingCartItem.imageUrl,
          quantity: existingCartItem.quantity - 1,
        ),
      );
    } else {
      _items.remove(productId); // Số lượng về 0 thì xóa luôn
    }
    notifyListeners();
  }

  // Xóa hẳn một món
  void removeItem(String productId) {
    _items.remove(productId);
    notifyListeners();
  }

  // Xóa hết (sau khi thanh toán xong)
  void clear() {
    _items = {};
    notifyListeners();
  }
}