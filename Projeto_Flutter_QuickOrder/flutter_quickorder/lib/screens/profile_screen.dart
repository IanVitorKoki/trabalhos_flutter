import 'package:flutter/material.dart';
import '../widgets/app_bar_simple.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: simpleAppBar('Perfil'),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            CircleAvatar(radius: 44, child: Icon(Icons.person, size: 44)),
            SizedBox(height: 12),
            Text('João da Silva', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 12),
            ListTile(title: Text('Meus pedidos'), trailing: Icon(Icons.chevron_right)),
            ListTile(title: Text('Endereços'), trailing: Icon(Icons.chevron_right)),
            ListTile(title: Text('Formas de pagamento'), trailing: Icon(Icons.chevron_right)),
            Spacer(),
            SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () {}, child: Text('Sair')))
          ],
        ),
      ),
    );
  }
}
