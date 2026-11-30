import 'package:ecommerce/controller/storage_controller.dart';
import 'package:ecommerce/model/login_model.dart';
import 'package:ecommerce/model/register_model.dart';
import 'package:ecommerce/routes/app_routes.dart';
import 'package:ecommerce/services/auth_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  // TextEditing Controller
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final conformPasswordController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final nameController = TextEditingController();

  var isLoading = false.obs;
  var isLoggedIn = false.obs;
  var hidePassword = true.obs;
  var message = RegisterModel(success: false, token: null, message: null).obs;
  var loginMeassage = LoginModel(
    success: false,
    token: null,
    message: null,
  ).obs;

  void checkAuth() {
    var token = StorageController().getToken();

    if (token != null) {
      Future.delayed(Duration(seconds: 3), () {
        Get.offNamed(AppRoutes.home);
      });
    } else {
      Future.delayed(Duration(seconds: 3), () {
        Get.offNamed(AppRoutes.login);
      });
    }
  }

  Future<bool> register() async {
    try {
      isLoading(true);
      var response = await AuthService.registerUser(
        nameController.text,
        emailController.text,
        passwordController.text,
        phoneNumberController.text,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        message.value = RegisterModel.fromJson(response.data);
        if (_isSuccess(message.value.success) || _isSuccess(_valueFor(response.data, 'status'))) {
          Get.snackbar('Registration successful', 'You can now log in to your account.');
          return true;
        }
        _showError(_responseMessage(response.data, 'Registration was not successful.'));
      }
      return false;
    } on DioException catch (error) {
      _showError(_errorMessage(error));
      return false;
    } catch (_) {
      _showError('Something went wrong. Please try again.');
      return false;
    } finally {
      isLoading(false);
    }
  }

  Future<bool> login() async {
    try {
      isLoading(true);
      var response = await AuthService.loginUser(
        emailController.text,
        passwordController.text,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        loginMeassage.value = LoginModel.fromJson(response.data);

        if (loginMeassage.value.success == true && loginMeassage.value.token != null) {
          await StorageController().saveToken(loginMeassage.value.token!);
          Get.snackbar('Login successful', 'Welcome back!');
          Get.offAllNamed(AppRoutes.home);
          return true;
        }
        _showError(loginMeassage.value.message ?? 'Invalid email or password.');
      }
      return false;
    } on DioException catch (error) {
      _showError(_errorMessage(error));
      return false;
    } catch (_) {
      _showError('Something went wrong. Please try again.');
      return false;
    } finally {
      isLoading(false);
    }
  }

  void _showError(String text) {
    Get.snackbar('Unable to continue', text);
  }

  bool _isSuccess(dynamic value) {
    return value == true ||
        value == 1 ||
        value?.toString().toLowerCase() == 'true' ||
        value?.toString().toLowerCase() == 'success';
  }

  dynamic _valueFor(dynamic data, String key) {
    return data is Map ? data[key] : null;
  }

  String _responseMessage(dynamic data, String fallback) {
    if (data is String && data.trim().isNotEmpty) return data;
    if (data is Map) {
      final message = data['message'];
      if (message is String && message.trim().isNotEmpty) return message;
      final errors = data['errors'];
      if (errors is Map) {
        for (final value in errors.values) {
          if (value is List && value.isNotEmpty) return value.first.toString();
          if (value != null) return value.toString();
        }
      }
    }
    return fallback;
  }

  String _errorMessage(DioException error) {
    final data = error.response?.data;
    if (data is Map<String, dynamic> && data['message'] is String) {
      return data['message'] as String;
    }
    return 'Please check your connection and try again.';
  }

  void logout(){
    StorageController().deleteToken();
    Get.offNamed(AppRoutes.login);
  }
  void togglePassword() {
    hidePassword.value = !hidePassword.value;
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    conformPasswordController.dispose();
    phoneNumberController.dispose();
    nameController.dispose();
    super.onClose();
  }

  @override
  void onInit() {
    checkAuth();
    super.onInit();
  }
}