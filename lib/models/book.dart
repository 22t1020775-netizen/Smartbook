class Book {
  final String id;
  final String title;
  final String author;
  final double price;
  final String imageUrl;
  final bool isAsset; // Để phân biệt ảnh mạng hay ảnh máy
  
  // --- CÁC TRƯỜNG MỚI THÊM ---
  final String description;
  final double rating;
  final int pageCount;
  final String language;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.price,
    required this.imageUrl,
    this.isAsset = false, // Mặc định là false (ảnh mạng)
    
    // Giá trị mặc định nếu không nhập
    this.description = "Đang cập nhật mô tả...",
    this.rating = 4.5,
    this.pageCount = 300,
    this.language = "Tiếng Việt",
  });
}