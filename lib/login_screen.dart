import 'package:flutter/material.dart';

// Dữ liệu người dùng mô phỏng sau khi đăng nhập thành công
const Map<String, dynamic> mockUserData = {
  "id": 1,
  "firstName": "Emily",
  "lastName": "Johnson",
  "maidenName": "Smith",
  "age": 29,
  "gender": "female",
  "email": "emily.johnson@x.dummyjson.com",
  "phone": "+81 965-431-3024",
  "username": "emilys",
  "password": "emilyspass",
  "birthDate": "1996-5-30",
  "image": "https://dummyjson.com/icon/emilys/128&quot;",
  "bloodGroup": "O-",
  "height": 193.24,
  "weight": 63.16,
  "eyeColor": "Green",
  "hair": {"color": "Brown", "type": "Curly"},
  "ip": "42.48.100.32",
  "address": {
    "address": "626 Main Street",
    "city": "Phoenix",
    "state": "Mississippi",
    "stateCode": "MS",
    "postalCode": "29112",
    "coordinates": {"lat": -77.16213, "lng": -92.084824},
    "country": "United States",
  },
  "macAddress": "47:fa:41:18:ec:eb",
  "university": "University of Wisconsin--Madison",
  "bank": {
    "cardExpire": "05/28",
    "cardNumber": "3693233511855044",
    "cardType": "Diners Club International",
    "currency": "GBP",
    "iban": "GB74MH2UZLR9TRPHYNU8F8",
  },
  "company": {
    "department": "Engineering",
    "name": "Dooley, Kozey and Cronin",
    "title": "Sales Manager",
    "address": {
      "address": "263 Tenth Street",
      "city": "San Francisco",
      "state": "Wisconsin",
      "stateCode": "WI",
      "postalCode": "37657",
      "coordinates": {"lat": 71.814525, "lng": -161.150263},
      "country": "United States",
    },
  },
  "ein": "977-175",
  "ssn": "900-590-289",
  "userAgent":
      "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/96.0.4664.93 Safari/537.36",
  "crypto": {
    "coin": "Bitcoin",
    "wallet": "0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a",
    "network": "Ethereum (ERC20)",
  },
  "role": "admin",
  // Mô phỏng accessToken
  "accessToken": "mock_jwt_access_token_1234567890",
};

/// ----------------------------------------------------------------------------
/// Màn hình Đăng nhập (LoginPage)
/// ----------------------------------------------------------------------------
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordVisible = false;

  // Hàm mô phỏng logic đăng nhập
  void _handleLogin() {
    // Trong môi trường thực tế, bạn sẽ gọi API và kiểm tra response.
    // Ở đây, ta mô phỏng Đăng nhập thành công và nhận dữ liệu + accessToken.

    String username = _usernameController.text;
    String password = _passwordController.text;

    // Kiểm tra mô phỏng (ví dụ: username là "emilys" và password là "emilyspass")
    if (username == mockUserData['username'] &&
        password == mockUserData['password']) {
      // Giả lập HTTP 200 OK và có accessToken
      print('HTTP Status Code: 200');
      print('Access Token: ${mockUserData['accessToken']}');

      // Chuyển sang màn hình Profile
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => ProfilePage(userData: mockUserData),
        ),
      );
    } else {
      // Xử lý đăng nhập thất bại (mô phỏng)
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tên người dùng hoặc mật khẩu không đúng.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF7FC), // Màu nền giống trong ảnh
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text(
                'Form Đăng nhập',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 249, 225, 104), // Màu xanh
                ),
              ),
              const SizedBox(height: 30),
              // Trường Tên người dùng
              TextField(
                controller: _usernameController,
                decoration: InputDecoration(
                  labelText: 'Tên người dùng',
                  prefixIcon: const Icon(Icons.person_outline),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Trường Mật khẩu
              TextField(
                controller: _passwordController,
                obscureText: !_isPasswordVisible,
                decoration: InputDecoration(
                  labelText: 'Mật khẩu',
                  prefixIcon: const Icon(Icons.lock_outline),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 30),
              // Nút Đăng nhập
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: _handleLogin,
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text(
                    'Đăng nhập',
                    style: TextStyle(fontSize: 18),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromARGB(255, 233, 250, 137), // Màu xanh
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ----------------------------------------------------------------------------
/// Màn hình Profile (ProfilePage)
/// ----------------------------------------------------------------------------
class ProfilePage extends StatelessWidget {
  final Map<String, dynamic> userData;

  const ProfilePage({super.key, required this.userData});

  // Hàm xử lý Đăng xuất
  void _handleLogout(BuildContext context) {
    // Quay lại màn hình Đăng nhập và loại bỏ tất cả các route khác
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const LoginPage()),
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hồ sơ Người dùng'),
        backgroundColor: Color.fromARGB(255, 246, 246, 104),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _handleLogout(context),
            tooltip: 'Đăng xuất',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundImage: NetworkImage(userData['image'] as String),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '${userData['firstName']} ${userData['lastName']}',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${userData['email']}',
                    style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
            const Divider(),
            _buildUserInfoTile(
              icon: Icons.person_outline,
              title: 'Tên đăng nhập',
              subtitle: userData['username'],
            ),
            _buildUserInfoTile(
              icon: Icons.work_outline,
              title: 'Chức danh',
              subtitle: userData['company']['title'],
            ),
            _buildUserInfoTile(
              icon: Icons.phone_android,
              title: 'Điện thoại',
              subtitle: userData['phone'],
            ),
            _buildUserInfoTile(
              icon: Icons.cake_outlined,
              title: 'Ngày sinh',
              subtitle: userData['birthDate'],
            ),
            _buildUserInfoTile(
              icon: Icons.location_on_outlined,
              title: 'Địa chỉ',
              subtitle:
                  '${userData['address']['address']}, ${userData['address']['city']}',
            ),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton.icon(
                onPressed: () => _handleLogout(context),
                icon: const Icon(Icons.logout),
                label: const Text('Đăng xuất'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromARGB(255, 236, 252, 118),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 10,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUserInfoTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF1E88E5)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
    );
  }
}