import 'package:flutter/material.dart';
import '../models/sample_models.dart';
import '../widgets/restaurant_card.dart';
import '../widgets/app_bar_simple.dart';
import '../routes.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: simpleAppBar('Restaurantes'),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Buscar restaurantes')),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: sampleRestaurants.length,
              itemBuilder: (_, i) => RestaurantCard(
                restaurant: sampleRestaurants[i],
                onTap: () => Navigator.pushNamed(context, Routes.restaurant, arguments: sampleRestaurants[i]),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, Routes.cart),
        child: const Icon(Icons.shopping_cart),
      ),
    );
  }
}
