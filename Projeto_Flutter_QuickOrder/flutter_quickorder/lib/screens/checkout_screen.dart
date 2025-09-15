import 'package:flutter/material.dart';
import '../widgets/app_bar_simple.dart';

class CheckoutScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: simpleAppBar('Checkout'),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            Text('Endereço de entrega', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            TextField(decoration: InputDecoration(labelText: 'Rua, número, complemento')),
            SizedBox(height: 12),
            Text('Forma de pagamento', style: TextStyle(fontWeight: FontWeight.bold)),
            RadioListTile(value: 'card', groupValue: 'card', onChanged: (_) {}, title: Text('Cartão de crédito')),
            RadioListTile(value: 'pix', groupValue: 'card', onChanged: (_) {}, title: Text('PIX')),
            Spacer(),
            SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/rating'), child: Text('Confirmar pagamento')))
          ],
        ),
      ),
    );
  }
}
