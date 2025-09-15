import 'package:flutter/material.dart';
import '../models/sample_models.dart';

class RestaurantCard extends StatelessWidget {
  final Restaurant restaurant;
  final VoidCallback? onTap;
  const RestaurantCard({required this.restaurant, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        onTap: onTap,
        leading: Image.asset(restaurant.image, width: 64, height: 64, fit: BoxFit.cover),
        title: Text(restaurant.name, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(restaurant.subtitle),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [Text(restaurant.rating.toString()), Icon(Icons.star, size: 16, color: Colors.amber)],
        ),
      ),
    );
  }
}
