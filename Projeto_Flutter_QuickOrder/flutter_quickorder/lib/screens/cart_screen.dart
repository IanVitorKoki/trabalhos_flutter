import 'package:flutter/material.dart';
import '../widgets/app_bar_simple.dart';
import '../routes.dart';

class CartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Simulação de itens
    final items = [
      {'name': 'X-Burguer', 'qty': 1, 'price': 22.50},
      {'name': 'Coca-Cola', 'qty': 2, 'price': 6.00},
    ];
    double total = items.fold(0, (s, e) => s + (e['price'] as double) * (e['qty'] as int));

    return Scaffold(
      appBar: simpleAppBar('Carrinho'),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (_, i) => ListTile(
                  title: Text(items[i]['name'] as String),
                  subtitle: Text('Quantidade: ${items[i]['qty']}'),
                  trailing: Text('R\$ ${(items[i]['price'] as double).toStringAsFixed(2)}'),
                ),
              ),
            ),
            Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [Text('Total', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), Text('R\$ ${total.toStringAsFixed(2)}')],
            ),
            SizedBox(height: 12),
            SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () => Navigator.pushNamed(context, Routes.checkout), child: Text('Finalizar pedido')))
          ],
        ),
      ),
    );
  }
}
