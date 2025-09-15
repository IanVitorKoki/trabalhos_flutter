import 'package:flutter/material.dart';
import '../widgets/app_bar_simple.dart';
import '../routes.dart';

class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: simpleAppBar('Login'),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(height: 20),
            TextField(decoration: InputDecoration(labelText: 'Email')),
            SizedBox(height: 12),
            TextField(decoration: InputDecoration(labelText: 'Senha'), obscureText: true),
            SizedBox(height: 20),
            ElevatedButton(onPressed: () {
              Navigator.pushReplacementNamed(context, Routes.home);
            }, child: Text('Entrar')),
            SizedBox(height: 12),
            TextButton(onPressed: () {
              Navigator.pushNamed(context, Routes.signup);
            }, child: Text('Criar conta'))
          ],
        ),
      ),
    );
  }
}
