import 'package:flutter/material.dart';
import '../widgets/app_bar_simple.dart';

class RatingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double rating = 4.0;
    return Scaffold(
      appBar: simpleAppBar('Avaliar pedido'),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            Text('Como foi sua experiência?', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 12),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(5, (i) => Icon(Icons.star, size: 36, color: i < rating ? Colors.amber : Colors.grey))),
            SizedBox(height: 12),
            TextField(maxLines: 4, decoration: InputDecoration(hintText: 'Deixe um comentário...')),
            Spacer(),
            SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/profile'), child: Text('Enviar avaliação')))
          ],
        ),
      ),
    );
  }
}
