import 'package:flutter/material.dart';
import '../models/sample_models.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback? onAdd;
  const ProductCard({required this.product, this.onAdd});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Row(
          children: [
            Image.asset(product.image, width: 80, height: 80, fit: BoxFit.cover),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name, style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text(product.description, maxLines: 2, overflow: TextOverflow.ellipsis),
                  SizedBox(height: 8),
                  Text('R\$ ${product.price.toStringAsFixed(2)}'),
                ],
              ),
            ),
            ElevatedButton(onPressed: onAdd ?? () {}, child: Text('Adicionar'))
          ],
        ),
      ),
    );
  }
}
