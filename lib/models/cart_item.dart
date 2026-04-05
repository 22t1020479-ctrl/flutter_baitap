import 'package:BAI02/main.dart';
import 'package:BAI02/models/product.dart'; // Kiểm tra kỹ đường dẫn này

class CartItem {
  final Product product; // Đặt tên là product
  final String sugar;
  final String ice;
  final String teaBase;
  final List<String> toppings;
  final String note;
  int quantity;

  CartItem({
    required this.product,
    required this.sugar,
    required this.ice,
    required this.teaBase,
    required this.toppings,
    required this.note,
    this.quantity = 1,
  });
}