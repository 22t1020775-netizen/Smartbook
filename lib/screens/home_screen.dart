import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

// Import các file cần thiết
import '../providers/book_provider.dart';
import '../providers/cart_provider.dart';
import '../models/book.dart';
import 'book_detail_screen.dart'; // Import để lấy routeName

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Gọi API lấy sách ngay khi mở app
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<BookProvider>(context, listen: false).fetchBooks();
    });
  }

  @override
  Widget build(BuildContext context) {
    final bookProvider = Provider.of<BookProvider>(context);
    final currencyFormat = NumberFormat.simpleCurrency(locale: 'vi_VN');

    return Scaffold(
      appBar: AppBar(
        title: Text("SmartBook", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
        actions: [
          // Nút giỏ hàng có hiện số lượng (Badge)
          Consumer<CartProvider>(
            builder: (_, cart, ch) => Badge(
              label: Text(cart.itemCount.toString()),
              isLabelVisible: cart.itemCount > 0,
              child: ch,
            ),
            child: IconButton(
              icon: Icon(Icons.shopping_cart_outlined),
              onPressed: () {
                Navigator.pushNamed(context, '/cart');
              },
            ),
          ),
          SizedBox(width: 15),
        ],
      ),
      body: bookProvider.isLoading
          ? Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(10.0),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // 2 cột
                  childAspectRatio: 0.7, // Tỷ lệ khung hình
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: bookProvider.books.length,
                itemBuilder: (context, index) {
                  final book = bookProvider.books[index];
                  return _buildBookItem(context, book, currencyFormat);
                },
              ),
            ),
    );
  }

  Widget _buildBookItem(BuildContext context, Book book, NumberFormat format) {
    // 1. Bọc trong GestureDetector để bắt sự kiện bấm vào xem chi tiết
    return GestureDetector(
      onTap: () {
        Navigator.of(context).pushNamed(
          BookDetailScreen.routeName,
          arguments: book, // Truyền toàn bộ object sách sang màn hình chi tiết
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
                child: Image.network(
                  book.imageUrl,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (ctx, err, stack) => Icon(Icons.book, size: 50, color: Colors.grey),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(book.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(book.author, style: TextStyle(fontSize: 12, color: Colors.grey)),
                  SizedBox(height: 4),
                  Text(format.format(book.price), style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    height: 30,
                    child: ElevatedButton(
                      onPressed: () {
                        // 2. Cập nhật hàm addItem đúng với CartProvider đã viết
                        Provider.of<CartProvider>(context, listen: false).addItem(
                          book.id,
                          book.price,
                          book.title,
                          book.imageUrl,
                        );
                        ScaffoldMessenger.of(context).hideCurrentSnackBar();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Đã thêm ${book.title} vào giỏ!"),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                      child: Text("Thêm vào giỏ", style: TextStyle(fontSize: 12)),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}