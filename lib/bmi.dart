import 'package:flutter/material.dart';

class BmiCalculatorScreen extends StatefulWidget {
  const BmiCalculatorScreen({super.key});

  @override
  _BmiCalculatorScreenState createState() => _BmiCalculatorScreenState();
}

class _BmiCalculatorScreenState extends State<BmiCalculatorScreen> {
  // Controllers để lấy giá trị từ TextField
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();

  // Biến lưu trữ kết quả và phân loại
  String _bmiResult = '';
  String _bmiCategory = '';

  @override
  void dispose() {
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  // Hàm Phân loại BMI
  void _categorizeBMI(double bmi) {
    String category;
    if (bmi < 18.5) {
      category = 'Thiếu cân';
    } else if (bmi >= 18.5 && bmi <= 24.9) {
      category = 'Bình thường';
    } else if (bmi >= 25.0 && bmi <= 29.9) {
      category = 'Thừa cân';
    } else {
      category = 'Béo phì';
    }

    // Cập nhật giao diện với kết quả
    setState(() {
      _bmiResult = 'Chỉ số BMI: ${bmi.toStringAsFixed(2)}, '; // Làm tròn 2 chữ số thập phân
      _bmiCategory = 'Phân loại: $category';
    });
  }

  // Hàm Tính toán BMI
  void _calculateBMI() {
    // 1. Lấy giá trị từ Controller và cố gắng chuyển thành số
    final double? weight = double.tryParse(_weightController.text);
    final double? heightCm = double.tryParse(_heightController.text);

    // 2. Kiểm tra dữ liệu nhập (Phải là số và chiều cao > 0)
    if (weight == null || heightCm == null || heightCm <= 0) {
      setState(() {
        _bmiResult = 'Vui lòng nhập số liệu hợp lệ.';
        _bmiCategory = '';
      });
      return;
    }

    // 3. Chuyển chiều cao từ cm sang mét (công thức cần mét)
    final double heightM = heightCm / 100;

    // 4. Tính BMI: BMI = Cân nặng (kg) / (Chiều cao (m) * Chiều cao (m))
    final double bmi = weight / (heightM * heightM);

    // 5. Phân loại và cập nhật trạng thái
    _categorizeBMI(bmi);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tính chỉ số BMI'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView( // Đảm bảo giao diện cuộn được nếu bàn phím hiện lên
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // Input Chiều cao
            TextField(
              controller: _heightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Chiều cao (cm)',
                hintText: 'Ví dụ: 175',
                border: OutlineInputBorder(),
                suffixIcon: Icon(Icons.height),
              ),
            ),
            const SizedBox(height: 20),
            // Input Cân nặng
            TextField(
              controller: _weightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Cân nặng (kg)',
                hintText: 'Ví dụ: 65.5',
                border: OutlineInputBorder(),
                suffixIcon: Icon(Icons.monitor_weight),
              ),
            ),
            const SizedBox(height: 30),
            // Nút tính toán
            ElevatedButton(
              onPressed: _calculateBMI,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text('TÍNH BMI', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 40),
            // Hiển thị kết quả BMI
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.teal.shade50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.teal.shade200),
              ),
              child: Column(
                children: [
                  const Divider(height: 15, color: Colors.teal),
                  Text(
                    _bmiResult.isEmpty ? 'Chưa có kết quả' : _bmiResult,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: _bmiResult.isEmpty ? Colors.grey : Colors.blueGrey.shade800),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _bmiCategory,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 20, fontStyle: FontStyle.italic, color: Colors.black54),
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