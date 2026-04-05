import 'package:flutter/material.dart';
import 'count.dart';
import 'login_screen.dart';
import 'dangnhap.dart';
import 'bmi.dart';
import 'classroom.dart';
import 'my_product.dart';
import 'myplace.dart';
import 'phanhoi.dart';
import 'doimau.dart';
import 'guide.dart';
import 'dangki.dart';
import 'screen/news_list.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Menu Bài Tập",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue.shade700,
        elevation: 4,
      ),
      backgroundColor: Colors.grey.shade100,
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          _buildMenuItem(context, "Bài 1: My Place", Icons.place, const MyPlace()),
          _buildMenuItem(context, "Bài 2: Classroom", Icons.class_, const MyWidget()),
          _buildMenuItem(context, "Bài 3: Địa điểm", Icons.map, const GuideScreen()),
          _buildMenuItem(context, "Bài 4: Đổi màu", Icons.color_lens, const ChangeColorApp()),
          _buildMenuItem(context, "Bài 5: Đếm số", Icons.exposure_plus_1, const CounterApp()),
          _buildMenuItem(context, "Bài 6: Form Đăng nhập", Icons.login, const LoginForm()),
          _buildMenuItem(context, "Bài 7: Đăng ký", Icons.app_registration, RegistrationScreen()),
          _buildMenuItem(context, "Bài 8: Phản hồi", Icons.feedback, const PhanHoiForm()),
          _buildMenuItem(context, "Bài 9: BMI", Icons.monitor_weight, const BmiCalculatorScreen()),
         // _buildMenuItem(context, "Bài 10: My Product", Icons.shopping_bag, const MyProduct()),
          _buildMenuItem(context, "Bài 11: News List (API)", Icons.newspaper, const NewsListScreen()),
          _buildMenuItem(context, "Bài 12: Đăng nhập", Icons.lock, const LoginPage()),
        ],
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context,
    String title,
    IconData icon,
    Widget page,
  ) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.blue.shade600,
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          );
        },
      ),
    );
  }
}
