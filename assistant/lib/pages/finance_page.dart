import 'package:flutter/material.dart';
import '../widgets/category_card.dart';

class FinancePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Finance')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            CategoryCard(
              title: 'Stocks',
              color: Colors.indigo,
              onTap: () => Navigator.pushNamed(context, '/stocks'),
            ),
            SizedBox(height: 12),
            CategoryCard(
              title: 'Calculators',
              color: Colors.blue,
              onTap: () => Navigator.pushNamed(context, '/calculators'),
            ),
          ],
        ),
      ),
    );
  }
}