import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:responsi_ppam/data/services/hive_service.dart';
import 'package:responsi_ppam/routes/app_routes.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  void _login() async {
    final user = await HiveService.getUser(_usernameController.text);

    if (user != null && user.password == _passwordController.text) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString("session", user.username);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Login berhasil!"), backgroundColor: Colors.green),
      );

      Navigator.pushReplacementNamed(context, AppRoutes.home);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Username/Password salah!"), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _usernameController, decoration: InputDecoration(labelText: "Username")),
            TextField(controller: _passwordController, decoration: InputDecoration(labelText: "Password"), obscureText: true),
            SizedBox(height: 20),
            ElevatedButton(onPressed: _login, child: Text("Login")),
            TextButton(
              onPressed: () => Navigator.pushReplacementNamed(
                  context, AppRoutes.register),
              child: Text(
                'Belum punya akun? Register',
              ),
            ),
          ],
        ),
      ),
    );
  }
}