import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/cart_provider.dart';
import '../config/theme.dart';
import 'checkout_screen.dart'; // Import màn hình thanh toán

class CartScreen extends StatelessWidget {
  static const routeName = '/cart';

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    final currencyFormat = NumberFormat.simpleCurrency(locale: 'vi_VN');
    
    // Chuyển map items thành list để hiển thị
    final cartItems = cart.items.values.toList();
    final productIds = cart.items.keys.toList();

    return Scaffold(
      appBar: AppBar(title: Text("Giỏ hàng của bạn")),
      body: Column(
        children: [
          // Phần Tổng cộng và nút Đặt hàng
          Card(
            margin: EdgeInsets.all(15),
            elevation: 3,
            child: Padding(
              padding: EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Tổng cộng:", style: TextStyle(fontSize: 16)),
                  Spacer(),
                  Chip(
                    label: Text(
                      currencyFormat.format(cart.totalAmount),
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                    backgroundColor: Colors.blue,
                  ),
                  SizedBox(width: 10),
                  
                  // --- NÚT ĐẶT HÀNG QUAN TRỌNG ---
                  ElevatedButton(
                    onPressed: () {
                      // 1. Kiểm tra nếu giỏ hàng trống
                      if (cart.totalAmount <= 0) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Giỏ hàng đang trống! Hãy thêm sách vào giỏ."),
                            duration: Duration(seconds: 2),
                          )
                        );
                        return;
                      }
                      
                      // 2. Chuyển sang màn hình Thanh Toán
                      Navigator.of(context).pushNamed(CheckoutScreen.routeName);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent, // Màu đỏ nổi bật
                      foregroundColor: Colors.white,
                    ),
                    child: Text("ĐẶT HÀNG"),
                  )
                ],
              ),
            ),
          ),
          
          SizedBox(height: 10),
          
          // Danh sách sản phẩm trong giỏ
          Expanded(
            child: cartItems.isEmpty 
              ? Center(child: Text("Chưa có sách nào trong giỏ hàng!"))
              : ListView.builder(
                  itemCount: cartItems.length,
                  itemBuilder: (ctx, i) {
                    var item = cartItems[i];
                    var productId = productIds[i];
                    
                    return Card(
                      margin: EdgeInsets.symmetric(horizontal: 15, vertical: 4),
                      child: Padding(
                        padding: EdgeInsets.all(8),
                        child: ListTile(
                          // Ảnh sách
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(5),
                            child: Image.network(
                              item.imageUrl, 
                              width: 50, height: 50, fit: BoxFit.cover,
                              errorBuilder: (ctx, err, stack) => Icon(Icons.book),
                            ),
                          ),
                          // Tên sách
                          title: Text(item.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                          // Giá tiền
                          subtitle: Text("Đơn giá: ${currencyFormat.format(item.price)}"),
                          // Nút tăng giảm số lượng
                          trailing: Container(
                            width: 120,
                            child: Row(
                              children: [
                                IconButton(
                                  icon: Icon(Icons.remove_circle_outline, color: Colors.red),
                                  onPressed: () => cart.removeSingleItem(productId),
                                ),
                                Text("${item.quantity}", style: TextStyle(fontWeight: FontWeight.bold)),
                                IconButton(
                                  icon: Icon(Icons.add_circle_outline, color: Colors.green),
                                  onPressed: () => cart.addItem(productId, item.price, item.title, item.imageUrl),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
          )
        ],
      ),
    );
  }
}