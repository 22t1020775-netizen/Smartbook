import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../models/book.dart';
import '../providers/cart_provider.dart';

class BookDetailScreen extends StatelessWidget {
  static const routeName = '/book-detail';

  @override
  Widget build(BuildContext context) {
    // Nhận dữ liệu từ màn hình trước
    final Book book = ModalRoute.of(context)!.settings.arguments as Book;
    final currencyFormat = NumberFormat.simpleCurrency(locale: 'vi_VN');

    return Scaffold(
      backgroundColor: Colors.white,
      // Nút Back và Giỏ hàng nằm đè lên ảnh (SliverAppBar) hoặc AppBar thường
      appBar: AppBar(
        title: Text("Chi tiết sách", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
        actions: [
          IconButton(icon: Icon(Icons.share), onPressed: () {}),
          SizedBox(width: 10),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. ẢNH BÌA SÁCH
                  Center(
                    child: Container(
                      height: 280,
                      margin: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 5))],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: book.isAsset 
                          ? Image.asset(book.imageUrl, fit: BoxFit.cover)
                          : Image.network(book.imageUrl, fit: BoxFit.cover),
                      ),
                    ),
                  ),

                  // 2. THÔNG TIN CƠ BẢN
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          currencyFormat.format(book.price),
                          style: TextStyle(color: Colors.red, fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 10),
                        Text(
                          book.title,
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, height: 1.3),
                        ),
                        SizedBox(height: 5),
                        Text("Tác giả: ${book.author}", style: TextStyle(fontSize: 16, color: Colors.grey[700])),
                        
                        SizedBox(height: 20),
                        
                        // 3. THANH THÔNG SỐ (Rating, Trang, Ngôn ngữ)
                        Container(
                          padding: EdgeInsets.symmetric(vertical: 15),
                          decoration: BoxDecoration(
                            color: Colors.grey[50],
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.grey[200]!),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _buildInfoItem(Icons.star, "${book.rating}", "Đánh giá", Colors.orange),
                              _buildDivider(),
                              _buildInfoItem(Icons.menu_book, "${book.pageCount}", "Trang", Colors.blue),
                              _buildDivider(),
                              _buildInfoItem(Icons.language, book.language, "Ngôn ngữ", Colors.purple),
                            ],
                          ),
                        ),

                        SizedBox(height: 25),

                        // 4. MÔ TẢ CHI TIẾT
                        Text("Giới thiệu sách", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        SizedBox(height: 10),
                        Text(
                          book.description,
                          style: TextStyle(fontSize: 16, height: 1.6, color: Colors.grey[800]),
                          textAlign: TextAlign.justify,
                        ),
                        SizedBox(height: 80), // Khoảng trống để không bị nút che
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // 5. THANH NÚT BẤM (Cố định ở dưới)
          Container(
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -2))],
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                       Provider.of<CartProvider>(context, listen: false).addItem(book.id, book.price, book.title, book.imageUrl);
                       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Đã thêm vào giỏ!")));
                    },
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 15),
                      side: BorderSide(color: Colors.blue),
                    ),
                    child: Text("Thêm vào giỏ", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
                SizedBox(width: 15),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Provider.of<CartProvider>(context, listen: false).addItem(book.id, book.price, book.title, book.imageUrl);
                      Navigator.of(context).pushNamed('/cart');
                    },
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 15),
                      backgroundColor: Colors.red,
                    ),
                    child: Text("Mua ngay", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  // Widget con để hiển thị từng mục thông tin nhỏ
  Widget _buildInfoItem(IconData icon, String value, String label, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 28),
        SizedBox(height: 5),
        Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        Text(label, style: TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }

  // Đường kẻ dọc phân cách
  Widget _buildDivider() {
    return Container(height: 30, width: 1, color: Colors.grey[300]);
  }
}