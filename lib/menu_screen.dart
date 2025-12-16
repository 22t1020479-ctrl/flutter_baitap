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
        title: const Text("Menu Bài Tập"),
      ),
      body: ListView(
        children: [
          _buildMenuItem(context, "Bài 1: My Place", const MyPlace()),
          _buildMenuItem(context, "Bài 2: Classroom", const MyWidget()),
          _buildMenuItem(context, "Bài 3: Địa điểm", const GuideScreen()),
          _buildMenuItem(context, "Bài 4: Đổi màu", const ChangeColorApp()),
          _buildMenuItem(context, "Bài 5: Đếm số", const CounterApp()),
          _buildMenuItem(context, "Bài 6: Form Đăng nhập (dangnhap)", const LoginForm()),
          _buildMenuItem(context, "Bài 7: Đăng ký", RegistrationScreen ()),
          _buildMenuItem(context, "Bài 8: Phản hồi", const PhanHoiForm()),
          _buildMenuItem(context, "Bài 9: BMI", const BmiCalculatorScreen()),
          _buildMenuItem(context, "Bài 10: My Product", const MyProduct()),
          _buildMenuItem(context, "Bài 11: New API", const NewsListScreen()),     
          _buildMenuItem(context, "Bài 12: Đăng nhập (login_screen)", const LoginPage()),
        ]
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, String title, Widget page) {
    return ListTile(
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => page),
        );
      },
    );
  }
}
