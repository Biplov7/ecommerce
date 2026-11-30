import 'package:dio/dio.dart';
import 'package:ecommerce/utils/dio_connector.dart';

class ProductServices {
  static Future<Response> getProduct() async {
    var response = await DioConnector.dio.get('products');
    return response;
  }
}