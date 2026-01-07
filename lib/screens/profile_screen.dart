import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

// Import các màn hình chức năng
import 'login_screen.dart';
import 'order_history_screen.dart';
import 'user_info_screen.dart'; // Import màn hình chỉnh sửa thông tin

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Lắng nghe dữ liệu từ AuthProvider
    // Khi cập nhật tên bên UserInfoScreen, màn hình này sẽ tự động đổi theo
    final auth = Provider.of<AuthProvider>(context);
    final user = auth.userInfo;

    return Scaffold(
      backgroundColor: Colors.grey[100], // Nền xám nhẹ
      appBar: AppBar(
        title: Text("Tài khoản", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blue,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.settings, color: Colors.white),
            onPressed: () {},
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. HEADER: THÔNG TIN USER (Màu xanh)
            Container(
              padding: EdgeInsets.fromLTRB(20, 10, 20, 30),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(25)),
              ),
              child: Row(
                children: [
                  // Avatar
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white, width: 3),
                      shape: BoxShape.circle,
                    ),
                    child: CircleAvatar(
                      radius: 35,
                      backgroundImage: NetworkImage(user['avatar'] ?? "https://i.pravatar.cc/300"),
                      backgroundColor: Colors.white,
                    ),
                  ),
                  SizedBox(width: 15),
                  // Tên và Email
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user['name'] ?? "Khách hàng",
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        SizedBox(height: 5),
                        Text(
                          user['email'] ?? "Chưa cập nhật email",
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                        SizedBox(height: 5),
                        // Nút chỉnh sửa nhỏ
                        InkWell(
                          onTap: () {
                            // Chuyển sang màn hình sửa thông tin
                            Navigator.of(context).pushNamed(UserInfoScreen.routeName);
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.edit, color: Colors.white, size: 12),
                                SizedBox(width: 5),
                                Text("Sửa hồ sơ", style: TextStyle(color: Colors.white, fontSize: 12)),
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),

            SizedBox(height: 20),

            // 2. MENU CHỨC NĂNG (Chia theo nhóm)
            
            // Nhóm 1: Đơn hàng
            _buildMenuSection(
              context,
              title: "Đơn hàng của tôi",
              children: [
                _buildMenuItem(context, Icons.history, "Lịch sử mua hàng", () {
                  Navigator.of(context).pushNamed(OrderHistoryScreen.routeName);
                }),
                _buildMenuItem(context, Icons.rate_review_outlined, "Đánh giá của tôi", () {}),
              ],
            ),

            // Nhóm 2: Tài khoản
            _buildMenuSection(
              context,
              title: "Tài khoản",
              children: [
                _buildMenuItem(context, Icons.person_outline, "Thông tin cá nhân", () {
                  Navigator.of(context).pushNamed(UserInfoScreen.routeName);
                }),
                _buildMenuItem(context, Icons.location_on_outlined, "Sổ địa chỉ", () {}),
                _buildMenuItem(context, Icons.payment, "Thẻ / Ngân hàng", () {}),
              ],
            ),

            // Nhóm 3: Cài đặt & Đăng xuất
            _buildMenuSection(
              context,
              title: "Cài đặt",
              children: [
                _buildMenuItem(context, Icons.notifications_none, "Thông báo", () {}),
                _buildMenuItem(context, Icons.language, "Ngôn ngữ", () {}),
                _buildMenuItem(context, Icons.headset_mic_outlined, "Hỗ trợ", () {}),
                
                // Nút Đăng xuất
                ListTile(
                  leading: Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(color: Colors.red[50], shape: BoxShape.circle),
                    child: Icon(Icons.logout, color: Colors.red, size: 20),
                  ),
                  title: Text("Đăng xuất", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                  onTap: () {
                    // Gọi hàm đăng xuất
                    auth.logout();
                    // Quay về màn hình Login và xóa hết lịch sử back
                    Navigator.of(context).pushNamedAndRemoveUntil(LoginScreen.routeName, (route) => false);
                  },
                ),
              ],
            ),
            
            SizedBox(height: 30),
            Text("Phiên bản 1.0.0", style: TextStyle(color: Colors.grey)),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Widget khung bao ngoài cho từng nhóm
  Widget _buildMenuSection(BuildContext context, {required String title, required List<Widget> children}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20, bottom: 8, top: 10),
          child: Text(title, style: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.bold, fontSize: 13)),
        ),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: Offset(0, 5))],
          ),
          child: Column(
            children: children,
          ),
        ),
        SizedBox(height: 10),
      ],
    );
  }

  // Widget từng dòng menu
  Widget _buildMenuItem(BuildContext context, IconData icon, String title, VoidCallback onTap) {
    return Column(
      children: [
        ListTile(
          leading: Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.blue[50], shape: BoxShape.circle),
            child: Icon(icon, color: Colors.blue, size: 20),
          ),
          title: Text(title, style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15)),
          trailing: Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey[300]),
          onTap: onTap,
        ),
        // Đường kẻ mờ ngăn cách (trừ mục cuối cùng)
        Divider(height: 1, indent: 70, endIndent: 20, color: Colors.grey[100]),
      ],
    );
  }
}