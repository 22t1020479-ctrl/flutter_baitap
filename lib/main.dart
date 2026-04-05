import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'models/cart_item.dart';

void main() {
  runApp(const HanneyMilkTeaApp());
}

class HanneyMilkTeaApp extends StatelessWidget {
  const HanneyMilkTeaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hanney Milk Tea - Premium Experience',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6F4E37),
          primary: const Color(0xFF6F4E37),
          secondary: const Color(0xFFA7C7E7),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class Product {
  final String name;
  final double price;
  final String imageUrl;
  final String category;
  final String ingredients;
  final String flavor;

  Product({
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.category,
    required this.ingredients,
    required this.flavor,
  });
}

final List<Product> menuData = [
  Product(name: 'Thanh Trà Hoa Sơn', price: 57000, category: 'Trà sữa', imageUrl: 'https://i.postimg.cc/sgbYNh5P/Thanh-Tra.png', ingredients: 'Trà ô long cao cấp, hoa sơn khô, sữa tươi thanh trùng.', flavor: 'Hương thơm thanh tao của hoa, vị béo nhẹ từ sữa tươi.'),
  Product(name: 'Trà Sữa Hanney CLassic', price: 45000, category: 'Trà sữa', imageUrl: 'https://i.postimg.cc/90NRw6p9/Bong-Dao-Olong-Dao-Trang-Sua.png', ingredients: 'Trà xanh ướp hoa nhài, bột kem béo thực vật.', flavor: 'Hương nhài nồng nàn, hậu vị ngọt thanh.'),
  Product(name: 'Sữa Tươi Trân Châu Đường Đen', price: 55000, category: 'Trà sữa', imageUrl: 'https://i.postimg.cc/Gm6fx9tC/Nhai-Cheese-Tra-Nhai-Kem-Pho-Mai.png', ingredients: 'Sữa tươi Đà Lạt milk, trân châu thủ công nấu đường đen.', flavor: 'Vị sữa nguyên bản kết hợp đường đen mật mía đậm đà.'),
  Product(name: 'Trà Sữa Ô Long Nướng', price: 48000, category: 'Trà sữa', imageUrl: 'https://i.postimg.cc/VNy7bTZm/Lan-Cheese-Hong-Tra-Phong-Lan-Kem-Pho-Mai.png', ingredients: 'Lá trà ô long nướng ở nhiệt độ cao, sữa đặc.', flavor: 'Vị trà đậm, thơm mùi khói đặc trưng.'),

  Product(name: 'Bông Đào (Olong Đào)', price: 55000, category: 'Trà trái cây', imageUrl: 'https://i.postimg.cc/wjFvt8jN/Thanh-Xoai-Tra-Xoai-Tuoi.png', ingredients: 'Cốt trà ô long thanh mát, đào miếng Hy Lạp, sả tươi.', flavor: 'Chua ngọt hài hòa, thơm hương đào tự nhiên.'),
  Product(name: 'Trà Nhài Bưởi Hồng', price: 59000, category: 'Trà trái cây', imageUrl: 'https://i.postimg.cc/85vNmqNL/Xoai-Tuyet-Xoai-Dua-Tuoi.png', ingredients: 'Trà nhài, bưởi hồng tươi tách múi, mật ong rừng.', flavor: 'Vị đắng nhẹ của vỏ bưởi xen lẫn vị ngọt mật ong.'),
  Product(name: 'Trà Dâu Tây Cam Sả', price: 62000, category: 'Trà trái cây', imageUrl: 'https://i.postimg.cc/VNxcvDnq/z6787487369582-5ef16b2dd65bb583cafa4d3b88913035.jpg', ingredients: 'Dâu tây Đà Lạt, cam vàng, sả, trà đen.', flavor: 'Đa tầng hương vị, giải nhiệt cực tốt.'),

  Product(name: 'Kem Mây (Milk Foam)', price: 15000, category: 'Topping extra', imageUrl: 'https://i.postimg.cc/J0BmKS8c/May-Kem-Frappe.png', ingredients: 'Heavy cream, muối biển, sữa tươi.', flavor: 'Lớp màng kem béo ngậy, mặn nhẹ đặc trưng.'),
  Product(name: 'Trân Châu Hoàng Kim', price: 10000, category: 'Topping extra', imageUrl: 'https://i.postimg.cc/wBVBmKxT/Tran-Chau-Tran-Chau-Hoang-Kim.png', ingredients: 'Bột năng thượng hạng, cốt trà ô long.', flavor: 'Dai giòn, thơm nồng mùi trà.'),
  Product(name: 'Kem Phô Mai Tươi', price: 12000, category: 'Topping extra', imageUrl: 'https://i.postimg.cc/NjvGCG56/Kem-Kem-Pho-Mai.png', ingredients: 'Phô mai viên, bột rau câu.', flavor: 'Bùi béo, tan ngay trong miệng.'),
];
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey _homeKey = GlobalKey();
  final GlobalKey _originKey = GlobalKey();
  final GlobalKey _menuKey = GlobalKey();
  final GlobalKey _promoKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  String selectedCategory = 'Tất cả';
  bool isLoggedIn = false;
  int userPoints = 0;
  String userName = "";
List<CartItem> cart = [];
List<Map<String, dynamic>> orderHistory = []; 

void _showFinalOrderSummary({
  required String name,
  required String phone,
  required String address,
  required String time,
  required String promo,
  required String payment,
}) {
  showDialog(
    context: context,
    barrierDismissible: false, 
    builder: (context) {
      return AlertDialog(
        backgroundColor: const Color(0xFFF8F0E5), 
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Center(child: Text('CHI TIẾT ĐƠN HÀNG', style: TextStyle(fontWeight: FontWeight.bold))),
        content: SizedBox(
          width: 450,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("THÔNG TIN NHẬN HÀNG", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.grey)),
                const SizedBox(height: 5),
                Text("• Khách hàng: $name"),
                Text("• Số điện thoại: $phone"),
                Text("• Địa chỉ: $address"),
                Text("• Giao lúc: $time"),
                Text("• Thanh toán: $payment"),
                if (promo.isNotEmpty) Text("• Khuyến mãi: $promo"),

                const Divider(height: 30),

                const Text("TRẠNG THÁI", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.grey)),
                const SizedBox(height: 5),
                const Text("🕒 Đang chuẩn bị món...", style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),

                const Divider(height: 30),

                const Text("DANH SÁCH MÓN", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.grey)),
                const SizedBox(height: 5),
                ...cart.map((item) => Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: Text("${item.quantity}x ${item.product.name}")),
                      Text("${(item.product.price * item.quantity).toInt()}đ"),
                    ],
                  ),
                )),

                const Divider(height: 30),
                                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("THÀNH TIỀN:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    Text("${totalAmount.toInt()} VNĐ", 
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.brown)),
                  ],
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Đã hủy đơn hàng")));
            },
            child: const Text("HỦY ĐƠN", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
          ),
      
ElevatedButton(
  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
  onPressed: () {
    setState(() {
      orderHistory.add({
        'name': name,
        'phone': phone,
        'address': address,
        'items': List.from(cart), 
        'total': totalAmount,
        'time': DateTime.now(),
      });
      
      cart.clear(); 
    });

    Navigator.pop(context); 
    
    _showOrderHistory();
  },
  child: const Text("HOÀN THÀNH", style: TextStyle(color: Colors.white)),
),
        ],
      );
    },
  );
}
void _showOrderHistory() {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        backgroundColor: const Color(0xFFF8F0E5),
        title: const Center(child: Text("LỊCH SỬ ĐƠN HÀNG", style: TextStyle(fontWeight: FontWeight.bold))),
        content: SizedBox(
          width: 500,
          child: orderHistory.isEmpty 
            ? const Text("Bạn chưa có đơn hàng nào.") 
            : SingleChildScrollView(
                child: Column(
                  children: orderHistory.reversed.map((order) { 
                    return Card(
                      margin: const EdgeInsets.only(bottom: 15),
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Ngày đặt: ${order['time'].toString().substring(0, 16)}", 
                                 style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.brown)),
                            const Divider(),
                            Text("Khách hàng: ${order['name']}"),
                            Text("Địa chỉ: ${order['address']}"),
                            const SizedBox(height: 5),
                            const Text("Món đã đặt:", style: TextStyle(fontSize: 12, color: Colors.grey)),
                            ...(order['items'] as List).map((item) => 
                              Text("• ${item.quantity}x ${item.product.name}")
                            ),
                            const Divider(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text("TỔNG TIỀN:", style: TextStyle(fontWeight: FontWeight.bold)),
                                Text("${order['total'].toInt()} VNĐ", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("ĐÓNG"),
          ),
        ],
      );
    },
  );
}
void showOrderHistory(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
        backgroundColor: Color(0xFFFDF5E6), 
        child: Container(
          padding: EdgeInsets.all(20),
          width: MediaQuery.of(context).size.width * 0.9,
          child: Column(
            mainAxisSize: MainAxisSize.min, 
            children: [
              Text(
                "LỊCH SỬ ĐƠN HÀNG",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              
              _buildOrderItem("2026-01-06 16:29", "3x Thanh Trà Hoa Sơn", "171000 VNĐ"),
              _buildOrderItem("2026-01-06 16:29", "4x Thanh Trà Hoa Sơn", "228000 VNĐ"),
              
              SizedBox(height: 20),
              Align(
                alignment: Alignment.bottomRight,
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text("ĐÓNG", style: TextStyle(color: Colors.brown)),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

Widget _buildOrderItem(String date, String items, String total) {
  return Container(
    margin: EdgeInsets.only(bottom: 10),
    padding: EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.5),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Ngày đặt: $date", style: TextStyle(fontWeight: FontWeight.bold)),
        Divider(),
        Text("Món đã đặt: \n• $items"),
        SizedBox(height: 5),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("TỔNG TIỀN:"),
            Text(total, style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
          ],
        ),
      ],
    ),
  );
}
void _showProductDetails(Product p) {
  showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          width: MediaQuery.of(context).size.width * 0.8, 
          height: 500,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: const Color(0xFFF8F0E5), 
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Expanded(
                flex: 1,
                child: Image.network(
                  p.imageUrl,
                  fit: BoxFit.cover,
                  height: double.infinity,
                ),
              ),
              Expanded(
                flex: 1,
                child: Padding(
                  padding: const EdgeInsets.all(30.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("TRÀ SỮA", style: TextStyle(color: Colors.brown[300], letterSpacing: 2)),
                      const SizedBox(height: 10),
                      Text(p.name, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, fontFamily: 'Serif')),
                      const SizedBox(height: 20),
                      const Text("THÀNH PHẦN", style: TextStyle(fontWeight: FontWeight.bold)),
                      const Text("Nguyên liệu cao cấp, hoa quả tươi sạch, pha chế thủ công."),
                      const SizedBox(height: 40),
                      Text("${p.price.toInt()} VNĐ", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                      const Spacer(),
                      
                      Row(
                        children: [
                          OutlinedButton(
                            onPressed: () => Navigator.pop(context),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                              side: const BorderSide(color: Colors.black12),
                            ),
                            child: const Text("← DANH MỤC", style: TextStyle(color: Colors.black)),
                          ),
                          const SizedBox(width: 10),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context); 
                              _showOrderOptionsDialog(p); 
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                            ),
                            child: const Text("ĐẶT HÀNG →", style: TextStyle(color: Colors.white)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
void _showOrderOptionsDialog(Product product) {
  String selectedSugar = '70%';
  String selectedIce = '100%';
  String selectedTea = 'Trà mặc định';
  List<String> selectedToppings = [];
  int quantity = 1;
  final noteController = TextEditingController();

  showDialog(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, setDialogState) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text('Tùy chỉnh: ${product.name}', 
              style: GoogleFonts.playfairDisplay(fontWeight: FontWeight.bold)),
          content: SizedBox(
            width: 450,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle('Chọn mức trà'),
                  _buildOptions(['Tăng trà', 'Giữ nguyên trà', 'Giảm trà'], selectedTea, 
                      (val) => setDialogState(() => selectedTea = val)),

                  _buildSectionTitle('Mức đường'),
                  _buildOptions(['0%', '30%', '50%', '70%', '100%', '120%'], selectedSugar, 
                      (val) => setDialogState(() => selectedSugar = val)),

                  _buildSectionTitle('Mức đá'),
                  _buildOptions(['Nóng', '0%', '30%','50%','70%', '100%'], selectedIce, 
                      (val) => setDialogState(() => selectedIce = val)),

                  _buildSectionTitle('Thêm Topping (+10.000đ)'),
                  Wrap(
                    spacing: 8,
                    children: ['Trân châu hoàng kim', 'Kem mây', 'Kem phô mai tươi'].map((t) {
                      final isSelected = selectedToppings.contains(t);
                      return FilterChip(
                        label: Text(t),
                        selected: isSelected,
                        onSelected: (val) => setDialogState(() {
                          val ? selectedToppings.add(t) : selectedToppings.remove(t);
                        }),
                      );
                    }).toList(),
                  ),

                  _buildSectionTitle('Ghi chú'),
                  TextField(
                    controller: noteController,
                    decoration: InputDecoration(
                      hintText: "Ví dụ: Ít trà nhiều sữa...",
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),

                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Số lượng', style: TextStyle(fontWeight: FontWeight.bold)),
                      Row(
                        children: [
                          IconButton(icon: const Icon(Icons.remove_circle_outline), 
                              onPressed: () => quantity > 1 ? setDialogState(() => quantity--) : null),
                          Text('$quantity', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          IconButton(icon: const Icon(Icons.add_circle_outline), 
                              onPressed: () => setDialogState(() => quantity++)),
                        ],
                      )
                    ],
                  ),
                ],
              ),
            ),
          ),
actions: [
              TextButton(onPressed: () => Navigator.pop(context), child: Text('HỦY')),
              ElevatedButton(
                onPressed: () {
                  
setState(() {
  cart.add(CartItem(
    product: product, 
    sugar: selectedSugar,
    ice: selectedIce,
    teaBase: selectedTea,
    toppings: List.from(selectedToppings),
    note: noteController.text,
    quantity: quantity,
  ));
});
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Đã thêm ${product.name} vào giỏ hàng!')),
                  );
                },
                child: Text('THÊM VÀO GIỎ'),
              ),
            ],
        );
      },
    ),
  );
}

Widget _buildOptions(List<String> options, String current, Function(String) onSelect) {
  return Wrap(
    spacing: 8,
    children: options.map((opt) => ChoiceChip(
      label: Text(opt),
      selected: current == opt,
      onSelected: (val) => onSelect(opt),
      selectedColor: const Color(0xFFA7C7E7),
    )).toList(),
  );
}

Widget _buildSectionTitle(String title) {
  return Padding(
    padding: const EdgeInsets.only(top: 15, bottom: 8),
    child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF6F4E37))),
  );
}
  void _addToCart(CartItem product) {
    setState(() {
      cart.add(product);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Đã thêm ${product} vào giỏ hàng!'),
        action: SnackBarAction(label: 'Xem giỏ hàng', onPressed: _showCartDialog),
      ),
    );
  }

double get totalAmount {
  return cart.fold(0, (sum, item) => sum + (item.product.price * item.quantity));
}  void _scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void _showAuthDialog({bool isLogin = true}) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Container(
          width: 400,
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                isLogin ? 'Chào mừng trở lại!' : 'Tạo tài khoản mới',
                style: GoogleFonts.playfairDisplay(fontSize: 28, fontWeight: FontWeight.bold, color: const Color(0xFF6F4E37)),
              ),
              const SizedBox(height: 10),
              Text(
                isLogin ? 'Vui lòng đăng nhập để tích điểm' : 'Đăng ký để nhận ngay 100 điểm thưởng',
                style: GoogleFonts.quicksand(color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              if (!isLogin) _buildAuthField(label: 'Họ và tên', icon: Icons.person),
              if (!isLogin) const SizedBox(height: 15),
              _buildAuthField(label: 'Email hoặc Số điện thoại', icon: Icons.email),
              const SizedBox(height: 15),
              _buildAuthField(label: 'Mật khẩu', icon: Icons.lock, isPassword: true),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    isLoggedIn = true;
                    userName = isLogin ? "Hoài Trinh" : "Người dùng mới";
                    userPoints = isLogin ? 250 : 100;
                  });
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Chào mừng $userName đã quay trở lại!')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6F4E37),
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(isLogin ? 'ĐĂNG NHẬP' : 'ĐĂNG KÝ NGAY', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 15),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  _showAuthDialog(isLogin: !isLogin);
                },
                child: Text(isLogin ? 'Chưa có tài khoản? Đăng ký' : 'Đã có tài khoản? Đăng nhập'),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAuthField({required String label, required IconData icon, bool isPassword = false}) {
    return TextField(
      obscureText: isPassword,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: const Color(0xFF6F4E37), size: 20),
        labelText: label,
        labelStyle: const TextStyle(fontSize: 14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        focusedBorder: OutlineInputBorder(borderSide: const BorderSide(color: Color(0xFF6F4E37)), borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                _buildPremiumHero(key: _homeKey),
                _buildOriginSection(key: _originKey), 
                _buildMenuSection(key: _menuKey),
                _buildPromoSection(key: _promoKey),
                _buildFooter(key: _contactKey),
              ],
            ),
          ),
          Positioned(
            top: 0, left: 0, right: 0,
            child: _buildNavBar(),
          ),
        ],
      ),
    );
  }

  Widget _buildNavBar() {
    return Container(
      height: 100,
      padding: const EdgeInsets.symmetric(horizontal: 50),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [const Color(0xFF6F4E37).withOpacity(0.4), Colors.transparent],
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'HAPPY CHILL DAY',
            style: GoogleFonts.playfairDisplay(
              fontSize: 22, fontWeight: FontWeight.bold, color: const Color(0xFF6F4E37), letterSpacing: 1.5,
            ),
          ),
          Row(
            children: [
              _navBtn('Trang chủ', _homeKey),
              _navBtn('Nguồn gốc', _originKey),
              _navBtn('Menu', _menuKey),
              _navBtn('Khuyến mãi', _promoKey),
              _navBtn('Liên hệ', _contactKey),
            ],
          ),
IconButton(
  icon: Stack(
    children: [
      const Icon(Icons.shopping_bag_outlined, size: 30, color: Color(0xFF6F4E37)),
      if (cart.isNotEmpty)
        Positioned(
          right: 0,
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
            child: Text('${cart.length}', style: const TextStyle(color: Colors.white, fontSize: 10)),
          ),
        )
    ],
  ),
  onPressed: _showCartDialog,
),
          
          isLoggedIn 
            ? Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
                ),
                child: Row(
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(userName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                        Text('⭐ $userPoints điểm', style: const TextStyle(color: Color(0xFF6F4E37), fontSize: 12, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(width: 12),
                    PopupMenuButton<String>(
      onSelected: (value) {
        // KIỂM TRA GIÁ TRỊ NGƯỜI DÙNG CHỌN
        if (value == 'history') {
          showOrderHistory(context); // Mở bảng lịch sử
        }
      },
      itemBuilder: (BuildContext context) {
        return [
          PopupMenuItem(value: 'profile', child: Text("Thông tin cá nhân")),
          PopupMenuItem(value: 'history', child: Text("Lịch sử mua hàng")),
          PopupMenuItem(value: 'logout', child: Text("Đăng xuất", style: TextStyle(color: Colors.red))),
        ];
      },
      icon: Icon(Icons.account_circle),
    ),
                  ],
                ),
              )
            : Row(
                children: [
                  TextButton(
                    onPressed: () => _showAuthDialog(isLogin: true),
                    child: const Text('Đăng nhập', style: TextStyle(color: Color(0xFF6F4E37), fontWeight: FontWeight.w600)),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () => _showAuthDialog(isLogin: false),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6F4E37),
                      foregroundColor: Colors.white,
                      elevation: 0,
                    ),
                    child: const Text('Đăng ký'),
                  ),
                ],
              ),
        ],
      ),
    );
  }

  Widget _navBtn(String title, GlobalKey key) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: InkWell(
        onTap: () => _scrollToSection(key),
        child: Text(
          title,
          style: GoogleFonts.quicksand(
            fontSize: 15, fontWeight: FontWeight.w600, color: const Color(0xFF4A3222),
          ),
        ),
      ),
    );
  }

  // --- 2. HERO SECTION ---
  Widget _buildPremiumHero({required Key key}) {
    return Container(
      key: key,
      height: 750,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color.fromARGB(255, 255, 255, 255), Color(0xFFF3F6F8)],
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Opacity(
              opacity: 0.3,
              child: Image.network('https://plus.unsplash.com/premium_photo-1667587245819-2bea7a93e7a1?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D', fit: BoxFit.cover),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 80, right: 80),
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Hanney', style: GoogleFonts.playfairDisplay(fontSize: 100, fontWeight: FontWeight.w400, color: const Color(0xFF6F4E37), height: 0.9)),
                      Text('Milk Tea', style: GoogleFonts.playfairDisplay(fontSize: 60, fontStyle: FontStyle.italic, color: const Color(0xFF9EA9B1))),
                      const SizedBox(height: 30),
                      Text(
                        'Một trải nghiệm trà sữa nghệ thuật, nơi hương vị truyền thống hòa quyện cùng sự tinh tế hiện đại.',
                        style: GoogleFonts.quicksand(fontSize: 30, color: Colors.black54, height: 1.6),
                      ),
                      const SizedBox(height: 40),
                      ElevatedButton(
                        onPressed: () => _scrollToSection(_menuKey),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6F4E37),
                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                        ),
                        child: const Text('KHÁM PHÁ NGAY', style: TextStyle(color: Colors.white)),
                      )
                    ],
                  ),
                ),
                Expanded(
                  flex: 0,
                  child: Image.network(
                    'https://i.postimg.cc/Zq3SQHbB/611272135-122181045392522227-4613181090074502504-n-removebg-preview-(1).png',
                    height: 800, fit: BoxFit.contain,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- 3. NGUỒN GỐC (PHẦN NÀY ĐÃ ĐƯỢC SỬA MỚI) ---
  Widget _buildOriginSection({required Key key}) {
    return Container(
      key: key,
      padding: const EdgeInsets.symmetric(vertical: 120, horizontal: 100),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.white, Color(0xFFF9F3EE)], 
          
        ),
      image: const DecorationImage(
        image: NetworkImage(
          'https://plus.unsplash.com/premium_photo-1667587245819-2bea7a93e7a1?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
        ),
        fit: BoxFit.cover, // Ảnh phủ kín toàn bộ khu vực menu
        opacity: 0.4,      // Độ mờ ảnh nền (0.3 như bạn yêu cầu)
      ),
    ),
      
      child: Row(
        
        
        children: [
          Expanded(
            flex: 1,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  right: -20, top: -20,
                  child: Opacity(opacity: 0.1, child: Icon(Icons.local_florist, size: 200, color: Color(0xFF6F4E37))),
                ),
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(200),
                    bottomRight: Radius.circular(200),
                  ),
                  child: Image.network(
                    'https://i.postimg.cc/ZRY7HN8Y/Phong-Lan-Hong-Tra-Sua-Phong-Lan.png',
                    height: 550, width: 450, fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 80),
          Expanded(
            flex: 1,
            
            
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Dệt hương thanh,\nDịu vị trà',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 56, 
                    fontWeight: FontWeight.bold, 
                    color: const Color(0xFF4A3222), 
                    height: 1.2
                  ),
                ),
                const SizedBox(height: 30),
                Container(width: 60, height: 2, color: const Color(0xFF6F4E37)),
                const SizedBox(height: 30),
                Text(
                  'Hanney được truyền cảm hứng từ những đồi trà xanh mướt của vùng cao nguyên. Chúng tôi dành hàng nghìn giờ để nghiên cứu tỉ lệ pha trộn hoàn hảo nhất giữa trà nguyên bản và sữa tươi thanh trùng.',
                  style: GoogleFonts.quicksand(
                    fontSize: 20, 
                    height: 1.8, 
                    color: Colors.black87,
                    fontWeight: FontWeight.w500
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Mỗi ly trà tại Hanney không chỉ là một thức uống, mà là một lời cam kết về chất lượng và sự tận tâm, mang lại cảm giác bình yên trong từng ngụm thưởng thức.',
                  style: GoogleFonts.quicksand(fontSize: 18, height: 1.8, color: Colors.black54),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }


Widget _buildMenuSection({required Key key}) {
  final categories = ['Tất cả sản phẩm', 'Trà sữa', 'Trà trái cây', 'Topping extra'];
  final filtered = selectedCategory == 'Tất cả sản phẩm' 
      ? menuData 
      : menuData.where((p) => p.category == selectedCategory).toList();

  return Container(
    key: key,
    padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 80),
    decoration: BoxDecoration(
      image: const DecorationImage(
        image: NetworkImage(
              'https://plus.unsplash.com/premium_photo-1667587245819-2bea7a93e7a1?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
        ),
        fit: BoxFit.cover, // Ảnh phủ kín toàn bộ khu vực menu
        opacity: 0.3,      // Độ mờ ảnh nền (0.3 như bạn yêu cầu)
      ),
    ),
    child: Column(
      children: [
        Text(
          'SẢN PHẨM CỦA HANNEY',
          style: GoogleFonts.playfairDisplay(
            fontSize: 40,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF4A3222),
          ),
        ),
        const SizedBox(height: 10),
        Container(width: 60, height: 2, color: const Color(0xFF6F4E37)),
        const SizedBox(height: 60),
        
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 250,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: categories.map((cat) => _buildCategoryTab(cat)).toList(),
              ),
            ),
            const SizedBox(width: 50),
            
            Expanded(
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.7,
                  crossAxisSpacing: 30,
                  mainAxisSpacing: 30,
                ),
                itemCount: filtered.length,
                itemBuilder: (context, index) => _buildPremiumCard(filtered[index]),
              ),
            )
          ],
        )
      ],
    ),
  );
}

  Widget _buildCategoryTab(String title) {
    bool isSelected = selectedCategory == title;
    return InkWell(
      onTap: () => setState(() => selectedCategory = title),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 15),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: isSelected ? 40 : 0,
              height: 1,
              color: const Color(0xFF6F4E37),
            ),
            const SizedBox(width: 10),
            Text(
              title.toUpperCase(),
              style: GoogleFonts.quicksand(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                color: isSelected ? const Color(0xFF6F4E37) : Colors.grey,
                letterSpacing: 1.2
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPremiumCard(Product p) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF9F9F9),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Image.network(p.imageUrl, fit: BoxFit.cover, height: double.infinity),
          ),
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(p.name, style: GoogleFonts.playfairDisplay(fontSize: 26, fontWeight: FontWeight.bold,  color: const Color.fromARGB(255, 48, 34, 28))),
                  const SizedBox(height: 5),
                  Text(p.flavor, style: GoogleFonts.quicksand(fontSize: 18, color: Colors.brown), maxLines: 2),
                  const SizedBox(height: 15),
                  Text('${p.price.toInt()}đ', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: const Color.fromARGB(255, 48, 34, 28))),
                  const Spacer(),
                  Row(
                    children: [
TextButton(
  onPressed: () => _showProductDetails(p), 
  child: const Text(
    "Tìm hiểu thêm",
    style: TextStyle(decoration: TextDecoration.underline, color: Colors.brown),
  ),
),
                      const SizedBox(width: 10),
                      ElevatedButton(
onPressed: () => _showOrderOptionsDialog(p),
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.black,
    foregroundColor: Colors.white,
  ),
  child: const Text('Đặt hàng →'),
)
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildCategoryItem(String title) {
    bool isSelected = selectedCategory == title || (selectedCategory == 'Tất cả' && title == 'Tất cả sản phẩm');
    return InkWell(
      onTap: () => setState(() => selectedCategory = title),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? const Color(0xFF6F4E37) : Colors.grey.shade400,
                  width: 2,
                ),
              ),
              child: isSelected 
                ? Center(child: Container(width: 8, height: 8, decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF6F4E37)))) 
                : null,
            ),
            const SizedBox(width: 15),
            Text(
              title,
              style: GoogleFonts.quicksand(
                fontSize: 16,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                color: isSelected ? const Color(0xFF6F4E37) : Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPremiumProductCard(Product product) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF3F6F8), 
        borderRadius: BorderRadius.circular(0), 
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              height: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(product.imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    product.name,
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 20, 
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF4A3222),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    product.ingredients,
                    style: GoogleFonts.quicksand(fontSize: 12, color: Colors.black45),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 15),
                  Text(
                    '${product.price.toInt()}đ',
                    style: GoogleFonts.quicksand(
                      fontSize: 18, 
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF6F4E37),
                    ),
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      TextButton(
                        onPressed: () {},
                        child: const Text('Tìm hiểu thêm', style: TextStyle(color: Colors.black87, fontSize: 12)),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                        ),
                        child: const Text('Đặt hàng →', style: TextStyle(fontSize: 12)),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
  void _showProductDetail(Product p) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
        child: Container(
          width: 800,
          height: 500,
          child: Row(
            children: [
              Expanded(child: Image.network(p.imageUrl, fit: BoxFit.cover, height: double.infinity)),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(p.category.toUpperCase(), style: const TextStyle(color: Color(0xFF6F4E37), letterSpacing: 2)),
                      const SizedBox(height: 10),
                      Text(p.name, style: GoogleFonts.playfairDisplay(fontSize: 32, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 20),
                      const Text('THÀNH PHẦN', style: TextStyle(fontWeight: FontWeight.bold)),
                      Text(p.ingredients, style: const TextStyle(color: Colors.black54, height: 1.5)),
                      const SizedBox(height: 20),
                      const Text('HƯƠNG VỊ', style: TextStyle(fontWeight: FontWeight.bold)),
                      Text(p.flavor, style: const TextStyle(color: Colors.black54, height: 1.5)),
                      const Spacer(),
                      Text('${p.price.toInt()} VNĐ', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 20),
                      
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  void _showCartDialog() {
final nameController = TextEditingController();
final phoneController = TextEditingController();
final addressController = TextEditingController();
final timeController = TextEditingController();
final promoController = TextEditingController();
String paymentMethod = "Tiền mặt";

showDialog(
    context: context,
    builder: (context) {
      return StatefulBuilder( 
        builder: (context, setDialogState) {
          return AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            title: Text('Giỏ hàng của bạn (${cart.length})', style: const TextStyle(fontFamily: 'Serif')),
            content: SizedBox(
              width: 500, 
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (cart.isEmpty)
                      const Padding(
                        padding: EdgeInsets.all(20),
                        child: Text("Giỏ hàng đang trống!"),
                      )
                    else
                      ...cart.map((item) => ListTile(
                        leading: Image.network(
                          item.product.imageUrl, 
                          width: 50, height: 50, fit: BoxFit.cover,
                        ),
                        title: Text(item.product.name),
                        subtitle: Text('Sl: ${item.quantity} - ${(item.product.price * item.quantity).toInt()}đ'),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline, color: Colors.red),
                          onPressed: () {
                            setState(() => cart.remove(item)); 
                            setDialogState(() {}); 
                          },
                        ),
                      )),

                    const Divider(height: 30),

                    const Text("THÔNG TIN GIAO HÀNG", style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    _buildTextField(nameController, "Họ và tên"),
                    _buildTextField(phoneController, "Số điện thoại"),
                    _buildTextField(addressController, "Địa chỉ giao hàng"),
                    _buildTextField(timeController, "Thời gian giao (Ví dụ: 15:30)"),
                    _buildTextField(promoController, "Mã khuyến mãi"),

                    const SizedBox(height: 15),
                    DropdownButtonFormField<String>(
                      value: paymentMethod,
                      decoration: const InputDecoration(border: OutlineInputBorder(), labelText: "Thanh toán"),
                      items: ["Tiền mặt", "Chuyển khoản MoMo", "Thẻ ngân hàng"]
                          .map((method) => DropdownMenuItem(value: method, child: Text(method)))
                          .toList(),
                      onChanged: (val) => setDialogState(() => paymentMethod = val!),
                    ),

                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('TỔNG CỘNG:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                        Text('${totalAmount.toInt()} VNĐ', 
                          style: const TextStyle(color: Colors.brown, fontWeight: FontWeight.bold, fontSize: 18)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(context), child: const Text("TIẾP TỤC MUA SẮM")),
            ElevatedButton(
  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF634832)),
  onPressed: () {
    Navigator.pop(context); 
        _showFinalOrderSummary(
      name: nameController.text,
      phone: phoneController.text,
      address: addressController.text,
      time: timeController.text,
      promo: promoController.text,
      payment: paymentMethod,
    );
  },
  child: const Text("XÁC NHẬN THANH TOÁN", style: TextStyle(color: Colors.white)),
),
            ],
          );
        },
      );
    },
  );
}

Widget _buildTextField(TextEditingController controller, String label) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      ),
    ),
  );
}
  
Widget _buildPromoSection({required Key key}) {
  return Container(
    key: key,
    width: double.infinity,
    color: const Color.fromARGB(255, 242, 232, 221).withOpacity(0.2),
    child: Stack(
      children: [
        Positioned.fill(
          child: Opacity(
            opacity: 0.3, 
            child: Image.network(
              'https://plus.unsplash.com/premium_photo-1667587245819-2bea7a93e7a1?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
              fit: BoxFit.cover,
            ),
          ),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 100),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: 1,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.network(
                    'https://i.postimg.cc/7L18xLpF/607724262-122181256388522227-5106211808948526568-n.jpg',
                    fit: BoxFit.cover,
                    height: 400,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.broken_image, size: 100, color: Colors.grey),
                  ),
                ),
              ),

              const SizedBox(width: 60),

              Expanded(
                flex: 1,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Icon(Icons.celebration, size: 60, color: const Color(0xFF4A3222)),
                    const SizedBox(height: 25),
                    Text(
                      'ƯU ĐÃI ĐẶC BIỆT',
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Mua 2 ly trà sữa Hanney Classic tặng ngay 1 Móc khóa xinh xắn',
                      style: TextStyle(fontSize: 20, height: 1.5),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
Widget _buildFooter({required Key key}) {
  return Container(
    key: key,
    width: double.infinity,
    padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 100),
    decoration: BoxDecoration(
      image: DecorationImage(
        image: NetworkImage('https://i.postimg.cc/T3FYyhNx/608059504-122180884382522227-1099803603098585851-n.jpg'), 
        fit: BoxFit.cover,
        colorFilter: ColorFilter.mode(
          Colors.white.withOpacity(0.3), 
          BlendMode.lighten,
        ),
      ),
    ),
    child: Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.keyboard_double_arrow_right, color: Colors.black54),
            const SizedBox(width: 15),
            Text(
              'Liên hệ Hanney',
              style: GoogleFonts.playfairDisplay(
                fontSize: 40,
                fontStyle: FontStyle.italic,
                color: const Color(0xFF2E3459),
              ),
            ),
            const SizedBox(width: 15),
            const Icon(Icons.keyboard_double_arrow_left, color: Colors.black54),
          ],
        ),
        const SizedBox(height: 50),

        Row(
          children: [
            _buildContactCard(
              icon: Icons.email_outlined,
              title: "Email",
              info: "hanney@gmail.com", 
            ),
            const SizedBox(width: 20),
            _buildContactCard(
              icon: Icons.facebook,
              title: "Facebook",
              info: "Hanneymilktea", 
            ),
            const SizedBox(width: 20),
            _buildContactCard(
              icon: Icons.camera_alt_outlined,
              title: "Instagram",
              info: "hanney_milktea", 
            ),
          ],
        ),
        
        const SizedBox(height: 60),
        const Text(
          '© 2026 HANNEY MILK TEA - All Rights Reserved',
          style: TextStyle(color: Colors.black45, fontSize: 12),
        ),
      ],
    ),
  );
}

Widget _buildContactCard({required IconData icon, required String title, required String info}) {
  return Expanded(
    child: Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: Color(0xFF2E3459), 
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                Text(
                  info,
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
}

class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: Image.network(product.imageUrl, height: 220, width: double.infinity, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 5),
                Text('${product.price.toInt()} VNĐ', style: const TextStyle(color: Color(0xFF6F4E37), fontSize: 18, fontWeight: FontWeight.w600)),
                const SizedBox(height: 15),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 45)),
                  child: const Text('Thêm vào giỏ'),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}