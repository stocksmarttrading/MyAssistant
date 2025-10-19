import 'package:flutter/material.dart';
import '../widgets/category_card.dart';

class HealthPage extends StatelessWidget {
  const HealthPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Health')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            CategoryCard(
              title: 'BMI Calculator',
              color: Colors.pink,
              onTap: () => Navigator.pushNamed(context, '/bmi'),
            ),
          ],
        ),
      ),
    );
  }
}