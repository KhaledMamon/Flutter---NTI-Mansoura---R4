
import 'package:dio/dio.dart';

class Product {
  final Dio dio = Dio();
  Future<List> getresponse() async {
    final response = await dio.get('https://dummyjson.com/products');
    List products = response.data['products'];

    // log('${products[0]['description']}');
    // log(response.toString());

    return products;
  }
}

class Category {
  final Dio dio = Dio();

  Future<List> getCatego() async {
    final categ = await dio.get('https://dummyjson.com/products/category-list');
    List catego = categ.data;

    return catego;
  }
}
