import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/cart_provider.dart';
import '../providers/order_provider.dart'; // <-- 1. QUAN TRỌNG: Import file này

class CheckoutScreen extends StatefulWidget {
  static const routeName = '/checkout';

  @override
  _CheckoutScreenState createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _addressController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    final total = cart.totalAmount;
    final currencyFormat = NumberFormat.simpleCurrency(locale: 'vi_VN');
    
    final cartItems = cart.items.values.toList();

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text("Thanh Toán", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- PHẦN 1: THÔNG TIN GIỎ HÀNG ---
              _buildSectionTitle(Icons.shopping_cart, "Thông Tin Giỏ Hàng"),
              
              Card(
                elevation: 2,
                color: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    children: [
                      cartItems.isEmpty 
                      ? Padding(
                          padding: EdgeInsets.all(20),
                          child: Text("Giỏ hàng đang trống", style: TextStyle(color: Colors.grey)),
                        )
                      : ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: cartItems.length,
                        itemBuilder: (ctx, i) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(4),
                                child: (cartItems[i].imageUrl.startsWith('http'))
                                ? Image.network(
                                    cartItems[i].imageUrl,
                                    width: 60, height: 80, fit: BoxFit.cover,
                                    errorBuilder: (_,__,___) => Container(width: 60, height: 80, color: Colors.grey[300]),
                                  )
                                : Image.asset(
                                    cartItems[i].imageUrl,
                                    width: 60, height: 80, fit: BoxFit.cover,
                                    errorBuilder: (_,__,___) => Container(width: 60, height: 80, color: Colors.grey[300]),
                                  ),
                              ),
                              SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(cartItems[i].title, 
                                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                      maxLines: 2, overflow: TextOverflow.ellipsis
                                    ),
                                    SizedBox(height: 4),
                                    Text("SL: ${cartItems[i].quantity}  x  ${currencyFormat.format(cartItems[i].price)}", 
                                      style: TextStyle(color: Colors.grey[600], fontSize: 13)
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      currencyFormat.format(cartItems[i].price * cartItems[i].quantity),
                                      style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                      Divider(),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Tổng thanh toán:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                            Text(
                              currencyFormat.format(total),
                              style: TextStyle(color: Colors.red, fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 24),

              // --- PHẦN 2: MÃ GIẢM GIÁ ---
              Padding(
                 padding: const EdgeInsets.only(bottom: 10),
                 child: Text("Mã Ưu Đãi", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
              _buildCouponCard("WELCOME10", "Giảm 10% đơn đầu tiên", "HSD: 30/12/2025"),
              _buildCouponCard("FREESHIP", "Miễn phí vận chuyển", "HSD: 30/12/2025"),
              
              SizedBox(height: 24),

              // --- PHẦN 3: THÔNG TIN GIAO HÀNG ---
              _buildSectionTitle(Icons.local_shipping, "Thông Tin Giao Hàng"),
              
              Card(
                elevation: 2,
                color: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                       _buildTextField(controller: _nameController, label: "Họ và tên", icon: Icons.person),
                       SizedBox(height: 15),
                       _buildTextField(controller: _phoneController, label: "Số điện thoại", icon: Icons.phone, isNumber: true),
                       SizedBox(height: 15),
                       _buildTextField(controller: _emailController, label: "Email", icon: Icons.email, isEmail: true),
                       SizedBox(height: 15),
                       _buildTextField(controller: _addressController, label: "Địa chỉ nhận hàng", icon: Icons.location_on),
                    ],
                  ),
                ),
              ),
              
              SizedBox(height: 30),
              
              // --- NÚT BẤM ĐẶT HÀNG ---
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: () {
                    if (cart.items.isEmpty) {
                       ScaffoldMessenger.of(context).showSnackBar(
                         SnackBar(content: Text("⚠️ Giỏ hàng đang trống!"), backgroundColor: Colors.orange)
                       );
                       return;
                    }

                    if (_formKey.currentState!.validate()) {
                      // Nếu mọi thứ OK -> Gọi hàm hiện Dialog
                      _showSuccessDialog(context, cart);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("❌ Vui lòng điền đủ thông tin!"), backgroundColor: Colors.red)
                      );
                    }
                  },
                  child: Text("XÁC NHẬN ĐẶT HÀNG", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                ),
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // --- CÁC WIDGET CON ---

  Widget _buildSectionTitle(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue),
          SizedBox(width: 8),
          Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isNumber = false,
    bool isEmail = false,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.phone : (isEmail ? TextInputType.emailAddress : TextInputType.text),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.grey),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 15),
        filled: true,
        fillColor: Colors.grey[50],
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) return 'Vui lòng nhập $label';
        if (isNumber && value.length < 10) return 'Số điện thoại không hợp lệ';
        if (isEmail && !value.contains('@')) return 'Email không đúng định dạng';
        return null;
      },
    );
  }

  Widget _buildCouponCard(String code, String description, String expiry) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.blue.withOpacity(0.3)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(Icons.discount, color: Colors.orange),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(code, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
                Text(description, style: TextStyle(fontSize: 12, color: Colors.black87)),
              ],
            ),
          ),
          Text(expiry, style: TextStyle(fontSize: 11, color: Colors.grey)),
        ],
      ),
    );
  }

  // --- LOGIC QUAN TRỌNG ĐÃ CẬP NHẬT ---
  void _showSuccessDialog(BuildContext context, CartProvider cart) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Column(
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 60),
            SizedBox(height: 10),
            Text("Đặt Hàng Thành Công!", style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: Text(
          "Cảm ơn bạn ${_nameController.text}.\nĐơn hàng sẽ được giao đến:\n${_addressController.text}",
          textAlign: TextAlign.center,
        ),
        actions: [
          Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              child: Text("Về Trang Chủ"),
              onPressed: () {
                // 1. LƯU ĐƠN HÀNG VÀO LỊCH SỬ (Kèm địa chỉ)
                Provider.of<OrderProvider>(context, listen: false).addOrder(
                  cart.items.values.toList(),
                  cart.totalAmount,
                  _addressController.text, // <-- Truyền địa chỉ người dùng nhập
                );

                // 2. XÓA GIỎ HÀNG SAU KHI LƯU
                cart.clear(); 
                
                // 3. ĐIỀU HƯỚNG VỀ TRANG CHỦ
                Navigator.of(ctx).pop(); // Tắt Dialog
                Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false); 
              },
            ),
          )
        ],
      ),
    );
  }
}