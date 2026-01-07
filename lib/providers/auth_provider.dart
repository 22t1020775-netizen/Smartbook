import 'package:flutter/material.dart';
import '../services/api_service.dart'; // Import Service xịn

class AuthProvider with ChangeNotifier {
  // Khởi tạo Service để giao tiếp với dữ liệu/bộ nhớ máy
  final ApiService _apiService = ApiService();

  // 1. Trạng thái Loading
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  // 2. Thông tin User (Giữ lại để hiển thị ở trang UserInfoScreen)
  // Mặc định để trống, khi đăng nhập/đăng ký xong sẽ cập nhật vào đây
  Map<String, String> _userInfo = {
    'name': 'Khách',
    'email': 'Chưa đăng nhập',
    'phone': '',
    'address': 'Chưa cập nhật',
    'avatar': 'https://i.pravatar.cc/300',
  };

  Map<String, String> get userInfo => _userInfo;

  // --- HÀM ĐĂNG NHẬP (Kết nối ApiService) ---
  Future<void> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      // Gọi service để kiểm tra (có check trong bộ nhớ máy)
      await _apiService.login(email, password);
      
      // Nếu thành công -> Cập nhật email vào hồ sơ để hiển thị
      _userInfo['email'] = email;
      // (Tạm thời tên vẫn để là Khách vì hàm login API chưa trả về tên, 
      // sẽ nâng cấp sau nếu bạn muốn)

    } catch (e) {
      // Nếu lỗi -> Ném ra ngoài để màn hình Login hiển thị Dialog lỗi
      rethrow; 
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // --- HÀM ĐĂNG KÝ (Cái bạn đang thiếu) ---
  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      // Gọi service để lưu vào bộ nhớ máy
      await _apiService.register(
        name: name,
        email: email,
        password: password,
        phone: phone,
      );

      // Đăng ký thành công -> Cập nhật ngay thông tin vào hồ sơ
      _userInfo['name'] = name;
      _userInfo['email'] = email;
      _userInfo['phone'] = phone;

    } catch (e) {
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // --- HÀM CẬP NHẬT HỒ SƠ (Giữ nguyên từ code cũ của bạn) ---
  void updateProfile(String name, String phone, String address) {
    _userInfo['name'] = name;
    _userInfo['phone'] = phone;
    _userInfo['address'] = address;
    notifyListeners();
  }

  // --- HÀM ĐĂNG XUẤT ---
  void logout() {
    // Reset lại dữ liệu
    _userInfo = {
      'name': 'Khách',
      'email': '',
      'phone': '',
      'address': '',
      'avatar': 'https://i.pravatar.cc/300',
    };
    notifyListeners();
  }
}