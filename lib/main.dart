/*import 'package:flutter/material.dart';
//import 'myplace.dart';
//import 'classroom.dart';
//import 'guide.dart';
//import 'doimau.dart';
//import 'count.dart';
//import 'dangnhap.dart';
//import 'dangki.dart';
//import 'phanhoi.dart';
//import 'bmi.dart';
//import 'my_product.dart';
//import 'screen/news_list.dart';
import 'login_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      //home: const MyPlace(),
      //home: const MyWidget(),
      //home: const GuideScreen(),
      //home: const ChangeColorApp(),
      //home: const CounterApp(),
      //home: const LoginForm(),
      //home: const RegistrationScreen(),
      //home: const PhanHoiForm(),
      //home: const BmiCalculatorScreen(),
      //home: const MyProduct(),
      //home: const NewsListScreen(),
      home: const LoginPage(),


      
    );
  }
}
*/
import 'package:flutter/material.dart';
import 'menu_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Menu Bài Tập",
      home: const MenuScreen(),
    );
  }
}
