import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

// Import các màn hình con
import 'home_screen.dart';
import 'cart_screen.dart';
import 'search_screen.dart';
import 'profile_screen.dart'; // <--- 1. QUAN TRỌNG: Import màn hình Profile mới

class MainScreen extends StatefulWidget {
  static const routeName = '/main-screen'; 

  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0; 

  // 2. Cập nhật danh sách màn hình: Thay LoginScreen bằng ProfileScreen
  final List<Widget> _pages = [
    HomeScreen(),      // Index 0: Trang chủ
    SearchScreen(),    // Index 1: Tìm kiếm
    CartScreen(),      // Index 2: Giỏ hàng
    ProfileScreen(),   // Index 3: Tài khoản (Chứa lịch sử đơn hàng)
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Hiển thị màn hình tương ứng với tab đang chọn
      body: _pages[_selectedIndex],
      
      bottomNavigationBar: Consumer<CartProvider>(
        builder: (_, cart, __) => BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          selectedItemColor: Colors.blue, 
          unselectedItemColor: Colors.grey,
          
          // Dùng fixed để hiển thị đều 4 nút
          type: BottomNavigationBarType.fixed, 
          
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Trang chủ',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search),
              label: 'Tìm kiếm',
            ),
            BottomNavigationBarItem(
              icon: Badge(
                label: Text(cart.itemCount.toString()),
                isLabelVisible: cart.itemCount > 0,
                child: Icon(Icons.shopping_cart),
              ),
              label: 'Giỏ hàng',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Tài khoản',
            ),
          ],
        ),
      ),
    );
  }
}