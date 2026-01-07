import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  static const routeName = '/login';

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passController = TextEditingController();
  bool _isLoading = false;

  // Hàm xử lý Đăng nhập
  Future<void> _handleLogin() async {
    // 1. Ẩn bàn phím
    FocusScope.of(context).unfocus();

    // 2. Bắt đầu loading
    setState(() {
      _isLoading = true;
    });

    try {
      // 3. Gọi Provider (Code mới không trả về true/false mà sẽ ném lỗi nếu thất bại)
      await Provider.of<AuthProvider>(context, listen: false).login(
        _emailController.text,
        _passController.text,
      );

      // 4. Nếu code chạy đến đây nghĩa là Đăng nhập thành công
      if (!mounted) return;
      // Chuyển sang màn hình chính (Giả sử route trang chủ là '/')
      Navigator.of(context).pushReplacementNamed('/'); 

    } catch (error) {
      // 5. Nếu có lỗi (sai pass, không có mạng...) -> Hiện thông báo
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text("Đăng nhập thất bại"),
          content: Text(error.toString().replaceAll("Exception: ", "")),
          actions: [
            TextButton(
              child: const Text("Thử lại"),
              onPressed: () => Navigator.of(ctx).pop(),
            )
          ],
        ),
      );
    } finally {
      // 6. Dù thành công hay thất bại cũng tắt loading
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF6a11cb), Color(0xFF2575fc)], // Gradient Tím Xanh
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              elevation: 8,
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Logo (Xử lý lỗi nếu không có ảnh)
                    Image.asset(
                      'assets/logo.png', 
                      height: 60, 
                      errorBuilder: (_,__,___) => Icon(Icons.book, size: 60, color: Colors.blue[800])
                    ),
                    const SizedBox(height: 10),
                    Text("Đăng Nhập", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blue[800])),
                    const Text("Chào mừng bạn quay trở lại", style: TextStyle(color: Colors.grey)),
                    const SizedBox(height: 20),

                    // Nút Social Login
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            icon: const Icon(Icons.g_mobiledata, color: Colors.red),
                            label: const Text("Google", style: TextStyle(color: Colors.black)),
                            onPressed: () {},
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton.icon(
                            icon: const Icon(Icons.facebook, color: Colors.white),
                            label: const Text("Facebook"),
                            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1877F2)),
                            onPressed: () {},
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const Text("hoặc", style: TextStyle(color: Colors.grey)),
                    const SizedBox(height: 20),

                    // Form nhập liệu
                    TextField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(labelText: "Email", prefixIcon: Icon(Icons.email), border: OutlineInputBorder()),
                    ),
                    const SizedBox(height: 15),
                    TextField(
                      controller: _passController,
                      obscureText: true,
                      decoration: const InputDecoration(labelText: "Mật khẩu", prefixIcon: Icon(Icons.lock), border: OutlineInputBorder()),
                    ),
                    
                    // Quên mật khẩu
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(onPressed: (){}, child: const Text("Quên mật khẩu?", style: TextStyle(color: Colors.red))),
                    ),

                    // Nút Đăng nhập
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: _isLoading 
                        ? const Center(child: CircularProgressIndicator())
                        : ElevatedButton(
                            onPressed: _handleLogin, // Gọi hàm xử lý mới
                            child: const Text("Đăng Nhập", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          ),
                    ),
                    
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Chưa có tài khoản? "),
                        GestureDetector(
                          onTap: () => Navigator.of(context).pushNamed(RegisterScreen.routeName),
                          child: const Text("Đăng ký ngay", style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}