import 'package:flutter/material.dart';
import '../widgets/app_bar_simple.dart';
import '../routes.dart';

class SplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FlutterLogo(size: 120),
            SizedBox(height: 24),
            Text('QuickOrder', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Peça sua refeição favorita em poucos toques', textAlign: TextAlign.center),
            SizedBox(height: 24),
            ElevatedButton(onPressed: () {
              Navigator.pushReplacementNamed(context, Routes.home);
            }, child: Text('Entrar no app (demo)'))
          ],
        ),
      ),
    );
  }
}
