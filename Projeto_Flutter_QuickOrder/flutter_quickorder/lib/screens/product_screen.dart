import 'package:flutter/material.dart';
import '../models/sample_models.dart';
import '../widgets/app_bar_simple.dart';
import '../routes.dart';

class ProductScreen extends StatelessWidget {
  final Product product;
  ProductScreen({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: simpleAppBar(product.name),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            Image.asset(product.image, width: double.infinity, height: 200, fit: BoxFit.cover),
            SizedBox(height: 12),
            Text(product.name, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(product.description),
            SizedBox(height: 12),
            Text('R\$ ${product.price.toStringAsFixed(2)}', style: TextStyle(fontSize: 18)),
            Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: () => Navigator.pushNamed(context, Routes.cart), child: Text('Adicionar ao carrinho')),
            )
          ],
        ),
      ),
    );
  }
}
