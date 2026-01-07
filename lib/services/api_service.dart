import 'dart:async';
import 'dart:convert'; // Cần để chuyển đổi dữ liệu sang dạng chữ (JSON)
import 'package:shared_preferences/shared_preferences.dart'; // Thư viện lưu trữ
import '../models/book.dart';
import '../data/mock_data.dart';

class ApiService {
  // Tên chìa khóa để lưu dữ liệu vào bộ nhớ máy
  static const String _storageKey = 'saved_users';

  Future<void> _delay() async {
    await Future.delayed(const Duration(seconds: 1));
  }

  // --- PHẦN 1: XỬ LÝ DỮ LIỆU USER (LƯU VÀO MÁY) ---

  // Hàm hỗ trợ: Lấy danh sách user đang lưu trong máy ra
  Future<List<Map<String, dynamic>>> _getLocalUsers() async {
    final prefs = await SharedPreferences.getInstance();
    // Lấy chuỗi JSON đã lưu
    final String? usersString = prefs.getString(_storageKey);
    
    if (usersString == null) return []; // Nếu chưa có gì thì trả về rỗng

    // Biến đổi từ chuỗi JSON -> List
    return List<Map<String, dynamic>>.from(json.decode(usersString));
  }

  // Hàm hỗ trợ: Lưu danh sách user mới vào máy
  Future<void> _saveLocalUsers(List<Map<String, dynamic>> users) async {
    final prefs = await SharedPreferences.getInstance();
    // Biến đổi từ List -> chuỗi JSON để lưu được
    final String usersString = json.encode(users);
    await prefs.setString(_storageKey, usersString);
  }

  // --- LOGIC LOGIN & REGISTER ---

  Future<bool> login(String email, String password) async {
    await _delay();

    // 1. Check Admin (tài khoản test cứng)
    if (email == "admin@gmail.com" && password == "123456") return true;

    // 2. Lấy danh sách user từ bộ nhớ máy
    final users = await _getLocalUsers();

    // 3. Tìm xem có ai trùng email và pass không
    final userExists = users.any((u) => u['email'] == email && u['password'] == password);

    if (userExists) return true;
    
    throw Exception('Email hoặc mật khẩu không đúng');
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    await _delay();

    // 1. Lấy danh sách cũ ra trước
    final users = await _getLocalUsers();

    // 2. Check trùng email
    if (users.any((u) => u['email'] == email)) {
      throw Exception('Email đã được sử dụng');
    }

    // 3. Thêm user mới vào danh sách
    users.add({
      'id': 'user_${DateTime.now().millisecondsSinceEpoch}',
      'name': name,
      'email': email,
      'password': password, // Thực tế không được lưu pass trần như này, nhưng mock thì OK
      'phone': phone,
    });

    // 4. LƯU NGAY VÀO BỘ NHỚ MÁY
    await _saveLocalUsers(users);
    
    print("Đã lưu user mới vào máy: $email");
    return true;
  }

  // --- PHẦN 2: QUẢN LÝ SÁCH (VẪN NHƯ CŨ) ---
  Future<List<Book>> fetchBooks() async {
    await _delay();
    try {
      return MockData.books;
    } catch (e) {
      print("Lỗi tải sách: $e");
      return [];
    }
  }
}