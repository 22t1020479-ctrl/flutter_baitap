
/*import 'package:BAI02/models/product.dart';
import 'package:dio/dio.dart';

class API {
  Future<List<Product>> getAllProduct() async {
    var dio = Dio();
    var url = 'https://fakestoreapi.com/products';
    try {
      var response = await dio.get(url);
      if (response.statusCode == 200) {
        List data = response.data;
        return data.map((json) => Product.fromJson(json)).toList();
      } else {
        throw Exception('Lỗi mã HTTP: ${response.statusCode}');
      }
    } catch (e) {
      print("Lỗi API hoặc parse JSON: $e");
      throw Exception("Lỗi API hoặc parse JSON: $e");
    }
  }
}

var testAPI = API();*/
