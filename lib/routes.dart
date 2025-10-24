import 'package:flutter/material.dart';
import 'package:uts/screen/product_detail.dart';
import 'screen/login.dart';
import 'screen/home.dart';
import 'screen/category_list_page.dart';
import 'screen/add_credit_card.dart';
import 'package:uts/screen/welcome_screen.dart';

class Routes {
  static const splash = '/';
  static const home = '/home';
  static const product = '/product';
  static const cart = '/cart';
  static const categories = '/categories';
  static const addCard = '/add_card';
  static const login = '/login';
  static const forgotPassword = '/forgot_password';
  static const String welcome = '/welcome';

  static var onboarding_page;

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      login: (_) => const LoginScreen(),
      home: (_) => const Home(),
      product: (context) {
        final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
        return ProductDetail(
          productName: args?['productName'] ?? '',
          productImage: args?['productImage'] ?? '',
          productPrice: args?['productPrice'] ?? 0.0,
          productWeight: args?['productWeight'] ?? '',
        );
      },
      categories: (_) => const CategoryListPage(),
      addCard: (_) => const AddCreditCard(),
      welcome: (context) => const WelcomeScreen(),
    };
  }
}
