import 'package:flutter/material.dart';
import 'package:responsi_ppam/data/models/user_model.dart';
import 'package:responsi_ppam/data/services/hive_service.dart';
import 'package:responsi_ppam/routes/app_routes.dart';

class RegisterPage extends StatefulWidget {
  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nimController = TextEditingController();
  final _fullNameController = TextEditingController();

  void _register() async {
    if (_formKey.currentState!.validate()) {
      final user = UserModel(
        username: _usernameController.text,
        password: _passwordController.text,
        nim: _nimController.text,
        fullName: _fullNameController.text,
        photoPath: "default",
      );

      await HiveService.addUser(user);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Register berhasil!"), backgroundColor: Colors.green),
      );

      Navigator.pushReplacementNamed(context, AppRoutes.login);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Form tidak valid!"), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Register")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _usernameController,
                decoration: InputDecoration(labelText: "Username"),
                validator: (val) => val!.isEmpty ? "Username wajib diisi" : null,
              ),
              TextFormField(
                controller: _passwordController,
                decoration: InputDecoration(labelText: "Password"),
                obscureText: true,
                validator: (val) => val!.isEmpty ? "Password wajib diisi" : null,
              ),
              TextFormField(
                controller: _nimController,
                decoration: InputDecoration(labelText: "NIM"),
                validator: (val) => val!.isEmpty ? "NIM wajib diisi" : null,
              ),
              TextFormField(
                controller: _fullNameController,
                decoration: InputDecoration(labelText: "Nama Lengkap"),
                validator: (val) => val!.isEmpty ? "Nama Lengkap wajib diisi" : null,
              ),
              SizedBox(height: 20),
              ElevatedButton(onPressed: _register, child: Text("Register")),
              TextButton(
                onPressed: () => Navigator.pushReplacementNamed(
                    context, AppRoutes.login),
                child: Text(
                  'Sudah punya akun',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}