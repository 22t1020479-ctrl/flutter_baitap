// dangki.dart
import 'package:flutter/material.dart';

// --- WIDGET CHÍNH: RegistrationScreen (Giữ nguyên) ---
class RegistrationScreen extends StatelessWidget {
  const RegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài tập Form và State'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Padding(
              padding: EdgeInsets.all(24.0),
              child: RegistrationForm(),
            ),
          ),
        ),
      ),
    );
  }
}

// --- WIDGET PHỤ: RegistrationForm (StatefulWidget) ---

class RegistrationForm extends StatefulWidget {
  const RegistrationForm({super.key});

  @override
  State<RegistrationForm> createState() => _RegistrationFormState();
}

class _RegistrationFormState extends State<RegistrationForm> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  // Biến trạng thái mới để quản lý việc ẩn/hiện mật khẩu
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  // Hàm xử lý khi nhấn nút Đăng ký
  void _submitForm() {
    // 1. Kiểm tra validation
    if (_formKey.currentState!.validate()) {
      // 2. Nếu hợp lệ, hiển thị thông báo thành công (SnackBar)
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('🎉 Đăng ký tài khoản thành công!'),
          backgroundColor: Colors.green.shade600,
          duration: const Duration(seconds: 3),
        ),
      );

      // (Tùy chọn) Xóa nội dung các trường sau khi đăng ký thành công
      _nameController.clear();
      _emailController.clear();
      _passwordController.clear();
      _confirmPasswordController.clear();
      // Reset trạng thái validation
      _formKey.currentState!.reset();
      
      // Đặt lại trạng thái ẩn mật khẩu (nếu cần)
      setState(() {
        _isPasswordVisible = false;
        _isConfirmPasswordVisible = false;
      });

    } else {
      // Nếu không hợp lệ
      debugPrint('Đăng ký thất bại. Vui lòng kiểm tra lại thông tin.');
    }
  }

  // Helper function để tạo các TextFormField có logic ẩn/hiện
  Widget _buildValidatedTextField({
    required TextEditingController controller,
    required String labelText,
    required String hintText,
    required IconData icon,
    required FormFieldValidator<String> validator,
    bool isPassword = false,
    bool isVisible = false, // Trạng thái hiện tại của visibility
    Function? toggleVisibility, // Hàm setState để thay đổi trạng thái
  }) {
    return TextFormField(
      controller: controller,
      // Dùng isVisible để quyết định có che nội dung hay không
      obscureText: isPassword && !isVisible, 
      validator: validator,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.grey),
        labelText: labelText,
        hintText: hintText,
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8.0)),
          borderSide: BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(8.0)),
          borderSide: BorderSide(color: Colors.deepPurple.shade700, width: 2),
        ),
        
        // Nút hiển thị/ẩn mật khẩu (chỉ hiển thị nếu là trường mật khẩu)
        suffixIcon: isPassword
            ? IconButton(
                icon: Icon(
                  isVisible ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                  color: Colors.grey,
                ),
                onPressed: () {
                  // Gọi hàm toggle Visibility được truyền vào từ build()
                  if (toggleVisibility != null) {
                    toggleVisibility(); 
                  }
                },
              )
            : null,
            
        contentPadding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 10.0),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          const Text(
            'Form Đăng ký tài khoản',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.deepPurple,
            ),
          ),
          
          const SizedBox(height: 30),

          // 1. Họ tên
          _buildValidatedTextField(
            controller: _nameController,
            labelText: 'Họ tên',
            hintText: 'Vui lòng nhập họ tên',
            icon: Icons.person,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Họ tên không được để trống.';
              }
              return null;
            },
          ),
          const SizedBox(height: 20),

          // 2. Email
          _buildValidatedTextField(
            controller: _emailController,
            labelText: 'Email',
            hintText: 'Vui lòng nhập email',
            icon: Icons.email,
            validator: (value) {
              if (value == null || !value.contains('@') || !value.contains('.')) {
                return 'Vui lòng nhập định dạng Email hợp lệ.';
              }
              return null;
            },
          ),
          const SizedBox(height: 20),

          // 3. Mật khẩu (Có nút ẩn/hiện)
          _buildValidatedTextField(
            controller: _passwordController,
            labelText: 'Mật khẩu',
            hintText: 'Vui lòng nhập mật khẩu',
            icon: Icons.lock,
            isPassword: true,
            isVisible: _isPasswordVisible, // Truyền trạng thái hiện tại
            toggleVisibility: () { // Hàm setState để thay đổi trạng thái
              setState(() {
                _isPasswordVisible = !_isPasswordVisible;
              });
            },
            validator: (value) {
              if (value == null || value.length < 6) {
                return 'Mật khẩu phải có ít nhất 6 ký tự.';
              }
              return null;
            },
          ),
          const SizedBox(height: 20),

          // 4. Xác nhận mật khẩu (Có nút ẩn/hiện)
          _buildValidatedTextField(
            controller: _confirmPasswordController,
            labelText: 'Xác nhận mật khẩu',
            hintText: 'Vui lòng xác nhận mật khẩu',
            icon: Icons.lock_open,
            isPassword: true,
            isVisible: _isConfirmPasswordVisible, // Truyền trạng thái hiện tại
            toggleVisibility: () { // Hàm setState để thay đổi trạng thái
              setState(() {
                _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
              });
            },
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Vui lòng xác nhận mật khẩu.';
              }
              if (value != _passwordController.text) {
                return 'Mật khẩu xác nhận không khớp.';
              }
              return null;
            },
          ),
          const SizedBox(height: 30),

          // 5. Nút Đăng ký (Gọi hàm _submitForm())
          ElevatedButton.icon(
            onPressed: _submitForm, // Gọi hàm kiểm tra validation và hiển thị SnackBar
            icon: const Icon(Icons.person_add),
            label: const Text(
              'Đăng ký',
              style: TextStyle(fontSize: 16),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ],
      ),
    );
  }
}