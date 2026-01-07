import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Import Config
import 'config/theme.dart';

// Import Providers
import 'providers/auth_provider.dart';
import 'providers/book_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/order_provider.dart';

// Import Screens
import 'screens/welcome_screen.dart';
import 'screens/register_screen.dart';
import 'screens/login_screen.dart';
import 'screens/main_screen.dart';
import 'screens/home_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/book_detail_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/order_history_screen.dart';
import 'screens/order_detail_screen.dart';
import 'screens/user_info_screen.dart'; // <--- 1. MỚI THÊM

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => BookProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => OrderProvider()),
      ],
      child: MaterialApp(
        title: 'SmartBook',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        
        // Màn hình đầu tiên
        initialRoute: WelcomeScreen.routeName,
        
        // Bản đồ điều hướng (Routes)
        routes: {
          // Nhóm Auth
          WelcomeScreen.routeName: (context) => WelcomeScreen(),
          RegisterScreen.routeName: (context) => RegisterScreen(),
          LoginScreen.routeName: (context) => LoginScreen(),

          // Nhóm Chính
          '/': (context) => MainScreen(), 
          MainScreen.routeName: (context) => MainScreen(),

          // Nhóm Chức năng Mua sắm
          CartScreen.routeName: (context) => CartScreen(),
          BookDetailScreen.routeName: (context) => BookDetailScreen(),
          CheckoutScreen.routeName: (context) => CheckoutScreen(),
          
          // Nhóm Đơn hàng
          OrderHistoryScreen.routeName: (context) => OrderHistoryScreen(),
          OrderDetailScreen.routeName: (context) => OrderDetailScreen(),
          
          // --- ROUTE MỚI CHO THÔNG TIN USER ---
          UserInfoScreen.routeName: (context) => UserInfoScreen(), // <--- 2. MỚI THÊM
        },
      ),
    );
  }
}