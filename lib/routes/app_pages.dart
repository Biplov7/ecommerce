import 'package:ecommerce/routes/app_routes.dart';
import 'package:ecommerce/view/home_view.dart';
import 'package:ecommerce/view/login_view.dart';
import 'package:ecommerce/view/register_view.dart';
import 'package:ecommerce/view/splash_view.dart';
import 'package:get/get.dart';

class AppPages {
  static final page = [
    GetPage(name: AppRoutes.splash, page: () => SplashView(),),
    GetPage(name: AppRoutes.register, page: () => RegisterView(),),
    GetPage(name: AppRoutes.login, page: () => LoginView(),),
    GetPage(name: AppRoutes.home, page: () => HomeView(),),
  ];
}