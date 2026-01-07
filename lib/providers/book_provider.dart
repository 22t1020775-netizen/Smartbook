import 'package:flutter/material.dart';
import '../models/book.dart';
// SỬA DÒNG NÀY: Trỏ đến api_service chứ không phải mock_data
import '../services/api_service.dart'; 

class BookProvider with ChangeNotifier {
  final ApiService _apiService = ApiService(); // Lúc này nó sẽ hết báo đỏ

  List<Book> _books = [];
  bool _isLoading = false;

  List<Book> get books => _books;
  bool get isLoading => _isLoading;

  Future<void> fetchBooks() async {
    _isLoading = true;
    notifyListeners();

    try {
      _books = await _apiService.fetchBooks();
    } catch (e) {
      print("Lỗi Provider: $e");
      _books = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}