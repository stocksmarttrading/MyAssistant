import 'package:flutter/material.dart';
import '../widgets/category_card.dart';

class CalculatorsPage extends StatelessWidget {
  const CalculatorsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculators')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            CategoryCard(
              title: 'EMI Calculator',
              color: Colors.deepPurple,
              onTap: () => Navigator.pushNamed(context, '/emi'),
            ),
          ],
        ),
      ),
    );
  }
}