import 'package:flutter/material.dart';
import 'package:responsi_ppam/features/auth/login_page.dart';
import 'package:responsi_ppam/features/auth/register_page.dart';
import 'package:responsi_ppam/features/detail_page.dart';
import 'package:responsi_ppam/features/home_page.dart';

class AppRoutes {
  static const String register = '/register';
  static const String login = '/login';
  static const String home = '/home';
  static const String detail = '/detail';

  static Map<String, WidgetBuilder> routes = {
    register: (context) => RegisterPage(),
    login: (context) => LoginPage(),
    home: (context) => HomePage(),
    detail: (context) {
      final args =
          ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
      return DetailPage(anime: args);
    },
  };
}