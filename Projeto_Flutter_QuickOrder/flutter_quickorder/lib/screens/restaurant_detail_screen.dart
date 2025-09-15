import 'package:flutter/material.dart';
import '../models/sample_models.dart';
import '../widgets/product_card.dart';
import '../widgets/app_bar_simple.dart';
import '../routes.dart';

class RestaurantDetailScreen extends StatelessWidget {
  final Restaurant restaurant;
  RestaurantDetailScreen({required this.restaurant});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: simpleAppBar(restaurant.name),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(restaurant.image, width: double.infinity, height: 180, fit: BoxFit.cover),
          Padding(
            padding: EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(restaurant.name, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    Text(restaurant.subtitle),
                  ],
                ),
                Column(children: [Text(restaurant.rating.toString()), Icon(Icons.star, color: Colors.amber)])
              ],
            ),
          ),
          Padding(padding: EdgeInsets.symmetric(horizontal: 12), child: Text('Cardápio', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
          Expanded(
            child: ListView.builder(
              itemCount: sampleProducts.length,
              itemBuilder: (_, i) => ProductCard(
                product: sampleProducts[i],
                onAdd: () => Navigator.pushNamed(context, Routes.cart),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
