import 'package:flutter/material.dart';
import '../widgets/app_bar_simple.dart';
import '../routes.dart';

class SignupScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: simpleAppBar('Cadastro'),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(decoration: InputDecoration(labelText: 'Nome')),
              SizedBox(height: 12),
              TextField(decoration: InputDecoration(labelText: 'Email')),
              SizedBox(height: 12),
              TextField(decoration: InputDecoration(labelText: 'Telefone')),
              SizedBox(height: 12),
              TextField(decoration: InputDecoration(labelText: 'Senha'), obscureText: true),
              SizedBox(height: 20),
              ElevatedButton(onPressed: () {
                Navigator.pushReplacementNamed(context, Routes.home);
              }, child: Text('Registrar'))
            ],
          ),
        ),
      ),
    );
  }
}
