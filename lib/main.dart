import 'package:flutter/material.dart';
import 'data/models/user_model.dart';
import 'routes/app_routes.dart';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(UserModelAdapter());
  await Hive.openBox<UserModel>("users");

  SharedPreferences prefs = await SharedPreferences.getInstance();
  String? session = prefs.getString("session");

  runApp(MyApp(initialRoute: session == null ? AppRoutes.login : AppRoutes.home));
}

class MyApp extends StatelessWidget {
  final String initialRoute;
  const MyApp({required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Anime App',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: initialRoute,
      routes: AppRoutes.routes,
    );
  }
}