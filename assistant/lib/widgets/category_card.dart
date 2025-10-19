import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  final String title;
  final Color color;
  final VoidCallback onTap;
  const CategoryCard({required this.title, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        color: color.withOpacity(0.9),
        child: Center(child: Text(title, style: TextStyle(color: Colors.white, fontSize: 18))),
      ),
    );
  }
}
