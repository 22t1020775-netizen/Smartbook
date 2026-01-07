import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/order_provider.dart';
import '../models/order.dart';
import 'order_detail_screen.dart'; // Import màn hình chi tiết

class OrderHistoryScreen extends StatelessWidget {
  static const routeName = '/orders';

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3, // 3 Tab chính
      child: Scaffold(
        appBar: AppBar(
          title: Text("Đơn hàng của tôi", style: TextStyle(color: Colors.black)),
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.black),
          bottom: TabBar(
            labelColor: Colors.blue,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.blue,
            indicatorWeight: 3,
            labelStyle: TextStyle(fontWeight: FontWeight.bold),
            tabs: [
              Tab(text: "Chờ xác nhận"),
              Tab(text: "Đang giao"),
              Tab(text: "Lịch sử"),
            ],
          ),
        ),
        body: Container(
          color: Colors.grey[100], // Nền xám nhẹ
          child: TabBarView(
            children: [
              // Tab 1: Đơn mới đặt (Chờ xác nhận)
              _OrderList(statusFilter: ['pending']),
              
              // Tab 2: Đang giao hàng
              _OrderList(statusFilter: ['shipping']),
              
              // Tab 3: Đã giao hoặc Đã hủy
              _OrderList(statusFilter: ['delivered', 'cancelled']),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrderList extends StatelessWidget {
  final List<String> statusFilter;

  const _OrderList({required this.statusFilter});

  @override
  Widget build(BuildContext context) {
    final orderData = Provider.of<OrderProvider>(context);
    final currencyFormat = NumberFormat.simpleCurrency(locale: 'vi_VN');

    // Lọc đơn hàng theo Tab
    final filteredOrders = orderData.orders.where((order) {
      return statusFilter.contains(order.status);
    }).toList();

    if (filteredOrders.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      padding: EdgeInsets.all(12),
      itemCount: filteredOrders.length,
      itemBuilder: (ctx, i) {
        final order = filteredOrders[i];
        
        // Xác định màu sắc và text trạng thái
        Color statusColor;
        String statusText;
        switch (order.status) {
          case 'pending': statusColor = Colors.orange; statusText = "Chờ xác nhận"; break;
          case 'shipping': statusColor = Colors.blue; statusText = "Đang vận chuyển"; break;
          case 'delivered': statusColor = Colors.green; statusText = "Hoàn thành"; break;
          case 'cancelled': statusColor = Colors.red; statusText = "Đã hủy"; break;
          default: statusColor = Colors.grey; statusText = "Khác";
        }

        return Card(
          elevation: 2,
          margin: EdgeInsets.only(bottom: 15),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          child: Column(
            children: [
              // 1. HEADER: Mã đơn & Trạng thái
              Container(
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Đơn hàng #${order.id}", style: TextStyle(fontWeight: FontWeight.bold)),
                    Text(statusText.toUpperCase(), style: TextStyle(color: statusColor, fontSize: 12, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),

              // 2. BODY: Hiển thị 1 sản phẩm đầu tiên đại diện
              InkWell(
                onTap: () {
                   Navigator.of(context).pushNamed(OrderDetailScreen.routeName, arguments: order);
                },
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Row(
                    children: [
                      // Ảnh sản phẩm
                      ClipRRect(
                        borderRadius: BorderRadius.circular(5),
                        child: (order.items[0].imageUrl.startsWith('http'))
                          ? Image.network(order.items[0].imageUrl, width: 60, height: 60, fit: BoxFit.cover)
                          : Image.asset(order.items[0].imageUrl, width: 60, height: 60, fit: BoxFit.cover),
                      ),
                      SizedBox(width: 15),
                      // Thông tin
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(order.items[0].title, 
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500), 
                                maxLines: 1, overflow: TextOverflow.ellipsis),
                            SizedBox(height: 5),
                            Text("x${order.items[0].quantity} sản phẩm", style: TextStyle(color: Colors.grey)),
                            if (order.items.length > 1)
                              Text("(và ${order.items.length - 1} sản phẩm khác...)", style: TextStyle(fontSize: 12, color: Colors.grey)),
                          ],
                        ),
                      ),
                      // Giá tiền
                      Text(currencyFormat.format(order.totalAmount), style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
              
              Divider(height: 1),

              // 3. FOOTER: Các nút chức năng (Quan trọng nhất)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text("Thành tiền: ", style: TextStyle(fontSize: 12)),
                    Text(currencyFormat.format(order.totalAmount), style: TextStyle(fontSize: 14, color: Colors.red, fontWeight: FontWeight.bold)),
                    Spacer(),
                    
                    // --- NÚT BẤM DỰA TRÊN TRẠNG THÁI ---
                    
                    // Nút XEM CHI TIẾT (Luôn hiện)
                    OutlinedButton(
                      onPressed: () {
                        Navigator.of(context).pushNamed(OrderDetailScreen.routeName, arguments: order);
                      },
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.grey[400]!),
                        padding: EdgeInsets.symmetric(horizontal: 15),
                      ),
                      child: Text("Chi tiết", style: TextStyle(color: Colors.black87)),
                    ),
                    SizedBox(width: 8),

                    // Nút HỦY ĐƠN (Chỉ hiện khi Chờ xác nhận)
                    if (order.status == 'pending')
                      ElevatedButton(
                        onPressed: () => _showCancelDialog(context, order.id),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                        child: Text("Hủy đơn", style: TextStyle(color: Colors.white)),
                      ),
                      
                    // Nút ĐÃ NHẬN HÀNG (Chỉ hiện khi Đang giao)
                    if (order.status == 'shipping')
                      ElevatedButton(
                        onPressed: () {
                          Provider.of<OrderProvider>(context, listen: false).completeOrder(order.id);
                        },
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                        child: Text("Đã nhận hàng", style: TextStyle(color: Colors.white)),
                      ),
                      
                    // Nút MUA LẠI (Chỉ hiện khi Hoàn thành/Đã hủy)
                    if (order.status == 'delivered' || order.status == 'cancelled')
                       ElevatedButton(
                        onPressed: () {
                           ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Đã thêm vào giỏ hàng!")));
                        },
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                        child: Text("Mua lại", style: TextStyle(color: Colors.white)),
                      ),
                  ],
                ),
              )
            ],
          ),
        );
      },
    );
  }

  // Widget hiển thị khi trống
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.assignment_outlined, size: 80, color: Colors.grey[300]),
          SizedBox(height: 10),
          Text("Chưa có đơn hàng nào", style: TextStyle(color: Colors.grey, fontSize: 16)),
        ],
      ),
    );
  }

  // Hộp thoại Hủy đơn
  void _showCancelDialog(BuildContext context, String orderId) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text("Xác nhận hủy"),
        content: Text("Bạn có chắc chắn muốn hủy đơn hàng này?"),
        actions: [
          TextButton(
            child: Text("Không"),
            onPressed: () => Navigator.of(ctx).pop(),
          ),
          TextButton(
            child: Text("Hủy Đơn", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
            onPressed: () {
              Provider.of<OrderProvider>(context, listen: false).cancelOrder(orderId);
              Navigator.of(ctx).pop();
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Đã hủy đơn hàng thành công")));
            },
          ),
        ],
      ),
    );
  }
}