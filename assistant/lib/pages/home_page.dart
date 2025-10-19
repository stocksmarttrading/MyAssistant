import 'package:flutter/material.dart';
import '../widgets/category_card.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Assistant Home')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: [
            CategoryCard(
              title: 'Finance',
              color: Colors.green,
              onTap: () => Navigator.pushNamed(context, '/finance'),
            ),
            CategoryCard(
              title: 'Health',
              color: Colors.teal,
              onTap: () => Navigator.pushNamed(context, '/health'),
            ),
            CategoryCard(
              title: 'Others',
              color: Colors.orange,
              onTap: () {}, // placeholder
            ),
          ],
        ),
      ),
    );
  }
}