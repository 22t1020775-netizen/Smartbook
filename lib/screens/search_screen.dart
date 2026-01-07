import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/book_provider.dart';
import '../providers/cart_provider.dart';
import '../models/book.dart';
import 'book_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  @override
  _SearchScreenState createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _keyword = "";

  @override
  Widget build(BuildContext context) {
    // Lấy dữ liệu sách
    final allBooks = Provider.of<BookProvider>(context).books;
    final currencyFormat = NumberFormat.simpleCurrency(locale: 'vi_VN');

    // Logic lọc: Nếu từ khóa rỗng thì hiện hết, ngược lại lọc theo tên
    final filteredBooks = _keyword.isEmpty
        ? allBooks
        : allBooks.where((book) => book.title.toLowerCase().contains(_keyword.toLowerCase())).toList();

    return Scaffold(
      backgroundColor: Colors.grey[100], // Nền xám nhẹ làm nổi bật thẻ sách
      appBar: AppBar(
        backgroundColor: Colors.blue, // Màu chủ đạo của App
        elevation: 0,
        title: Container(
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(5),
          ),
          child: TextField(
            controller: _searchController,
            autofocus: false,
            onChanged: (value) => setState(() => _keyword = value),
            decoration: InputDecoration(
              hintText: "Tìm sách, tác giả...",
              hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
              prefixIcon: Icon(Icons.search, color: Colors.grey, size: 20),
              suffixIcon: _keyword.isNotEmpty
                  ? IconButton(
                      icon: Icon(Icons.close, color: Colors.grey, size: 20),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _keyword = "");
                      },
                    )
                  : null,
              contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 10),
              border: InputBorder.none,
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          // Dòng thông báo kết quả (nếu đang tìm)
          if (_keyword.isNotEmpty)
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(10),
              color: Colors.white,
              child: Text("Kết quả tìm kiếm cho: \"$_keyword\"", style: TextStyle(color: Colors.black87)),
            ),

          // Lưới sản phẩm
          Expanded(
            child: filteredBooks.isEmpty
                ? _buildEmptyState()
                : GridView.builder(
                    padding: EdgeInsets.all(8),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, // 2 Cột
                      childAspectRatio: 0.65, // Tỷ lệ chiều cao/rộng của thẻ (Chỉnh số này để thẻ dài/ngắn)
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                    ),
                    itemCount: filteredBooks.length,
                    itemBuilder: (context, index) {
                      return _buildProductCard(context, filteredBooks[index], currencyFormat);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // Widget hiển thị khi không tìm thấy
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, size: 80, color: Colors.grey[300]),
          SizedBox(height: 10),
          Text("Không tìm thấy sản phẩm nào", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  // Widget Thẻ Sản Phẩm (Thiết kế giống Shopee/Tiki)
  Widget _buildProductCard(BuildContext context, Book book, NumberFormat format) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).pushNamed(
          BookDetailScreen.routeName,
          arguments: book,
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(5),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 2, offset: Offset(0, 1))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Ảnh sản phẩm
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(5)),
                child: book.isAsset
                    ? Image.asset(book.imageUrl, width: double.infinity, fit: BoxFit.cover)
                    : Image.network(book.imageUrl, width: double.infinity, fit: BoxFit.cover, errorBuilder: (_,__,___) => Icon(Icons.image_not_supported)),
              ),
            ),
            
            // 2. Thông tin chi tiết
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tên sách
                  Text(
                    book.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 4),
                  
                  // Đánh giá sao và Đã bán
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.orange, size: 12),
                      SizedBox(width: 2),
                      Text("${book.rating}", style: TextStyle(fontSize: 10, color: Colors.grey[700])),
                      SizedBox(width: 8),
                      Text("|", style: TextStyle(color: Colors.grey[300], fontSize: 10)),
                      SizedBox(width: 8),
                      Text("Đã bán 1k+", style: TextStyle(fontSize: 10, color: Colors.grey[600])),
                    ],
                  ),
                  SizedBox(height: 6),
                  
                  // Giá và Nút thêm giỏ
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        format.format(book.price),
                        style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 15),
                      ),
                      // Nút tròn nhỏ thêm vào giỏ
                      InkWell(
                        onTap: () {
                          Provider.of<CartProvider>(context, listen: false).addItem(
                            book.id, book.price, book.title, book.imageUrl
                          );
                          ScaffoldMessenger.of(context).hideCurrentSnackBar();
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Đã thêm vào giỏ!"), duration: Duration(milliseconds: 500)));
                        },
                        child: Container(
                          padding: EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.blue),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.add_shopping_cart, size: 14, color: Colors.blue),
                        ),
                      )
                    ],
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