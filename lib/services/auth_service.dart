import 'package:dio/dio.dart';
import 'package:ecommerce/utils/dio_connector.dart';

class AuthService {
  static Future<Response> registerUser(String name, String email, String password,String number) async {
    var response = await DioConnector.dio.post('register',data: {
      "name": name,
      "email": email,
      "password": password,
      "number": number,
    });
    return response;
  }

  static Future<Response> loginUser(String email, String password) async {
    var response = await DioConnector.dio.post('login', data: {
      'email': email,
      'password': password
    });
    return response;
  }
}
