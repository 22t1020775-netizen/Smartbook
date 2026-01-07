import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/order.dart';

class OrderDetailScreen extends StatelessWidget {
  static const routeName = '/order-detail';

  @override
  Widget build(BuildContext context) {
    // Nhận dữ liệu Order từ màn hình trước gửi sang
    final Order order = ModalRoute.of(context)!.settings.arguments as Order;
    final currencyFormat = NumberFormat.simpleCurrency(locale: 'vi_VN');
    final dateFormat = DateFormat('dd/MM/yyyy HH:mm');

    // Xác định màu sắc và chữ hiển thị theo trạng thái
    Color statusColor;
    String statusText;
    switch (order.status) {
      case 'pending': statusColor = Colors.orange; statusText = "Chờ xác nhận"; break;
      case 'shipping': statusColor = Colors.blue; statusText = "Đang giao hàng"; break;
      case 'delivered': statusColor = Colors.green; statusText = "Hoàn thành"; break;
      case 'cancelled': statusColor = Colors.red; statusText = "Đã hủy"; break;
      default: statusColor = Colors.grey; statusText = "Không xác định";
    }

    return Scaffold(
      appBar: AppBar(title: Text("Chi tiết đơn hàng"), backgroundColor: Colors.white, elevation: 1),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Trạng thái đơn
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(color: statusColor.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
              child: Column(
                children: [
                  Text("Trạng thái đơn hàng", style: TextStyle(color: Colors.grey)),
                  SizedBox(height: 5),
                  Text(statusText.toUpperCase(), style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 18)),
                ],
              ),
            ),
            SizedBox(height: 20),

            // 2. Địa chỉ nhận hàng
            Text("Địa chỉ nhận hàng", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            SizedBox(height: 5),
            Card(
              child: ListTile(
                leading: Icon(Icons.location_on, color: Colors.blue),
                title: Text(order.shippingAddress ?? "Không có địa chỉ"),
                subtitle: Text(dateFormat.format(order.createdAt)),
              ),
            ),
            SizedBox(height: 20),

            // 3. Danh sách sản phẩm
            Text("Sản phẩm (${order.items.length})", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: order.items.length,
              itemBuilder: (ctx, i) {
                final item = order.items[i];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Row(
                    children: [
                      // Hiển thị ảnh (Check xem là ảnh mạng hay ảnh asset)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(5),
                        child: item.imageUrl.startsWith('http')
                            ? Image.network(item.imageUrl, width: 60, height: 60, fit: BoxFit.cover, errorBuilder: (_,__,___)=>Icon(Icons.image))
                            : Image.asset(item.imageUrl, width: 60, height: 60, fit: BoxFit.cover, errorBuilder: (_,__,___)=>Icon(Icons.image)),
                      ),
                      SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontWeight: FontWeight.bold)),
                            Text("${currencyFormat.format(item.price)} x ${item.quantity}", style: TextStyle(color: Colors.grey)),
                          ],
                        ),
                      ),
                      Text(currencyFormat.format(item.price * item.quantity), style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                );
              },
            ),
            Divider(thickness: 1, height: 30),

            // 4. Tổng tiền
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Tổng tiền thanh toán:", style: TextStyle(fontSize: 16)),
                Text(currencyFormat.format(order.totalAmount), style: TextStyle(color: Colors.red, fontSize: 20, fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}