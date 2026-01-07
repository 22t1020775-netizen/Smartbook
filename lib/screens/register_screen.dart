import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart'; // Đảm bảo import đúng file AuthProvider

class RegisterScreen extends StatefulWidget {
  static const routeName = '/register';

  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // Controllers quản lý dữ liệu nhập
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passController = TextEditingController();
  final _confirmPassController = TextEditingController();

  // Hàm xử lý khi bấm nút Đăng Ký
  Future<void> _submit() async {
    // 1. Kiểm tra các ô nhập liệu (Validate)
    if (!_formKey.currentState!.validate()) {
      return; // Nếu sai định dạng thì dừng lại
    }

    try {
      // 2. Gọi Provider để lưu dữ liệu vào bộ nhớ máy
      // (Hàm này sẽ ném lỗi nếu email bị trùng)
      await Provider.of<AuthProvider>(context, listen: false).register(
        name: _nameController.text,
        email: _emailController.text,
        password: _passController.text,
        phone: _phoneController.text,
      );

      // 3. Nếu thành công -> Hiện thông báo
      if (!mounted) return; // Kiểm tra màn hình còn tồn tại không
      showDialog(
        context: context,
        barrierDismissible: false, // Bắt buộc bấm OK
        builder: (ctx) => AlertDialog(
          title: const Text("Thành công"),
          content: const Text("Tài khoản đã được tạo! Vui lòng đăng nhập."),
          actions: [
            TextButton(
              child: const Text("OK"),
              onPressed: () {
                Navigator.of(ctx).pop(); // Đóng hộp thoại
                Navigator.of(context).pop(); // Quay về màn hình Đăng nhập
              },
            )
          ],
        ),
      );

    } catch (error) {
      // 4. Nếu lỗi (ví dụ trùng Email) -> Hiện thông báo lỗi
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text("Lỗi Đăng Ký"),
          content: Text(error.toString().replaceAll("Exception: ", "")),
          actions: [
            TextButton(
              child: const Text("Đóng"),
              onPressed: () => Navigator.of(ctx).pop(),
            )
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Nền Gradient giống thiết kế
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF6a11cb), Color(0xFF2575fc)], // Tím xanh
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              elevation: 10,
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      Text("Đăng Ký Tài Khoản", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blue[800])),
                      const SizedBox(height: 5),
                      const Text("Tạo tài khoản để mua sắm tại SmartBook", style: TextStyle(color: Colors.grey)),
                      const SizedBox(height: 20),

                      // Họ và tên
                      TextFormField(
                        controller: _nameController,
                        decoration: const InputDecoration(labelText: "Họ và tên", prefixIcon: Icon(Icons.person), border: OutlineInputBorder()),
                        validator: (val) => val!.isEmpty ? "Vui lòng nhập họ tên" : null,
                      ),
                      const SizedBox(height: 15),

                      // Email
                      TextFormField(
                        controller: _emailController,
                        decoration: const InputDecoration(labelText: "Email", prefixIcon: Icon(Icons.email), border: OutlineInputBorder()),
                        keyboardType: TextInputType.emailAddress,
                        validator: (val) => !val!.contains("@") ? "Email không hợp lệ" : null,
                      ),
                      const SizedBox(height: 15),

                      // Số điện thoại
                      TextFormField(
                        controller: _phoneController,
                        decoration: const InputDecoration(labelText: "Số điện thoại", prefixIcon: Icon(Icons.phone), border: OutlineInputBorder()),
                        keyboardType: TextInputType.phone,
                        validator: (val) => val!.length < 9 ? "Số điện thoại không hợp lệ" : null,
                      ),
                      const SizedBox(height: 15),

                      // Mật khẩu
                      TextFormField(
                        controller: _passController,
                        obscureText: true,
                        decoration: const InputDecoration(labelText: "Mật khẩu", prefixIcon: Icon(Icons.lock), border: OutlineInputBorder()),
                        validator: (val) => val!.length < 6 ? "Mật khẩu phải trên 6 ký tự" : null,
                      ),
                      const SizedBox(height: 15),

                      // Xác nhận mật khẩu
                      TextFormField(
                        controller: _confirmPassController,
                        obscureText: true,
                        decoration: const InputDecoration(labelText: "Nhập lại mật khẩu", prefixIcon: Icon(Icons.lock_outline), border: OutlineInputBorder()),
                        validator: (value) {
                          if (value != _passController.text) return "Mật khẩu không khớp";
                          return null;
                        },
                      ),
                      const SizedBox(height: 25),

                      // Nút Đăng ký
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: _submit, // Gọi hàm _submit khi bấm nút
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue[800], // Màu nền nút
                            foregroundColor: Colors.white, // Màu chữ
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          child: const Text("Đăng Ký", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        ),
                      ),
                      
                      const SizedBox(height: 10),
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text("Đã có tài khoản? Đăng nhập ngay"),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}