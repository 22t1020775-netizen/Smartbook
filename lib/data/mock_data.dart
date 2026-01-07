// File: lib/data/mock_data.dart (hoặc đường dẫn tùy bạn chọn)
import '../models/book.dart';

class MockData {
  static final List<Book> books = [
    // Sách 1: Dùng ảnh trong máy (Assets)
    Book(
      id: '1',
      title: 'Đắc Nhân Tâm',
      author: 'Dale Carnegie',
      price: 86000,
      imageUrl: 'assets/images/DacNhanTam2.jpeg',
      isAsset: true,
      rating: 4.8,
      pageCount: 320,
      language: "Tiếng Việt",
      description: "Cuốn sách nổi tiếng nhất mọi thời đại về nghệ thuật giao tiếp và thu phục lòng người. Những lời khuyên bổ ích về cách ứng xử giúp bạn thành công hơn trong cuộc sống.",
    ),
    // Sách 2: Dùng ảnh mạng (Fahasa)
    Book(
      id: '2',
      title: 'Nhà Giả Kim',
      author: 'Paulo Coelho',
      price: 79000,
      imageUrl: 'https://cdn0.fahasa.com/media/catalog/product/i/m/image_195509_1_36793.jpg',
      isAsset: false,
      rating: 4.9,
      pageCount: 228,
      language: "Tiếng Việt",
      description: "Tiểu thuyết về chuyến phiêu du theo đuổi vận mệnh của cậu bé chăn cừu Santiago, giúp người đọc thấu hiểu ý nghĩa sâu xa của hạnh phúc và ước mơ.",
    ),
    // Sách 3: Dùng ảnh mạng (Unsplash - link cũ lỗi thì dùng link này hoặc giữ nguyên)
    Book(
      id: '3',
      title: 'Harry Potter',
      author: 'J.K. Rowling',
      price: 150000,
      imageUrl: 'https://images-na.ssl-images-amazon.com/images/S/compressed.photo.goodreads.com/books/1474154022i/3.jpg',
      isAsset: false,
      rating: 5.0,
      pageCount: 400,
      language: "Tiếng Anh",
      description: "Huyền thoại về cậu bé phù thủy Harry Potter và những người bạn tại trường Hogwarts. Một thế giới phép thuật đầy màu sắc và những cuộc phiêu lưu kịch tính.",
    ),
    // Sách 4: Dùng ảnh trong máy (Assets)
    Book(
      id: '4',
      title: 'Lập Trình Java',
      author: 'Oracle Press',
      price: 120000,
      imageUrl: 'assets/images/LapTrinhJaVa.png',
      isAsset: true,
      rating: 4.5,
      pageCount: 550,
      language: "Tiếng Việt",
      description: "Giáo trình cơ bản dành cho người mới bắt đầu học Java. Cung cấp kiến thức nền tảng vững chắc về lập trình hướng đối tượng.",
    ),
    // Sách 5: Dùng ảnh mạng (Amazon)
    Book(
      id: '5',
      title: 'Clean Code',
      author: 'Robert C. Martin',
      price: 350000,
      imageUrl: 'https://m.media-amazon.com/images/I/51E2055ZGUL._AC_UF1000,1000_QL80_.jpg',
      isAsset: false,
      rating: 4.9,
      pageCount: 464,
      language: "Tiếng Anh",
      description: "Cuốn sách gối đầu giường của mọi lập trình viên. Hướng dẫn cách viết code sạch, dễ đọc, dễ bảo trì và chuyên nghiệp.",
    ),
    // Sách 6
    Book(
      id: '6',
      title: 'Tuổi Trẻ Đáng Giá Bao Nhiêu',
      author: 'Rosie Nguyễn',
      price: 65000,
      imageUrl: 'https://images.unsplash.com/photo-1491841550275-ad7854e35ca6?auto=format&fit=crop&q=80&w=500',
      isAsset: false,
      rating: 4.7,
      pageCount: 280,
      language: "Tiếng Việt",
      description: "Cuốn sách self-help nổi tiếng dành cho giới trẻ Việt Nam, khơi dậy cảm hứng sống, học tập và làm việc hết mình.",
    ),
    // Sách 7
    Book(
      id: '7',
      title: 'Dế Mèn Phiêu Lưu Ký',
      author: 'Tô Hoài',
      price: 50000,
      imageUrl: 'https://images.unsplash.com/photo-1519681393784-d120267933ba?auto=format&fit=crop&q=80&w=400',
      isAsset: false,
      rating: 4.8,
      pageCount: 190,
      language: "Tiếng Việt",
      description: "Tác phẩm văn học thiếu nhi kinh điển của Việt Nam về cuộc phiêu lưu của chú Dế Mèn qua bao vùng đất lạ.",
    ),
    // Sách 8
    Book(
      id: '8',
      title: 'Mắt Biếc',
      author: 'Nguyễn Nhật Ánh',
      price: 110000,
      imageUrl: 'https://images.unsplash.com/photo-1512820790803-83ca734da794?auto=format&fit=crop&q=80&w=400',
      isAsset: false,
      rating: 4.6,
      pageCount: 300,
      language: "Tiếng Việt",
      description: "Câu chuyện tình yêu đơn phương buồn man mác của Ngạn dành cho Hà Lan, gắn liền với tuổi thơ và làng Đo Đo.",
    ),
    // Sách 9
    Book(
      id: '9',
      title: 'Tắt Đèn',
      author: 'Ngô Tất Tố',
      price: 45000,
      imageUrl: 'https://images.unsplash.com/photo-1481627834876-b7833e8f5570?auto=format&fit=crop&q=80&w=400',
      isAsset: false,
      rating: 4.5,
      pageCount: 210,
      language: "Tiếng Việt",
      description: "Bức tranh chân thực và đau lòng về cuộc sống khốn cùng của người nông dân Việt Nam dưới chế độ thực dân phong kiến.",
    ),
    // Sách 10
    Book(
      id: '10',
      title: 'Số Đỏ',
      author: 'Vũ Trọng Phụng',
      price: 55000,
      imageUrl: 'https://images.unsplash.com/photo-1524578271613-d550eacf6090?auto=format&fit=crop&q=80&w=400',
      isAsset: false,
      rating: 4.7,
      pageCount: 240,
      language: "Tiếng Việt",
      description: "Tiểu thuyết trào phúng xuất sắc đả kích xã hội tư sản thành thị Việt Nam những năm 1930-1940.",
    ),
  ];
}