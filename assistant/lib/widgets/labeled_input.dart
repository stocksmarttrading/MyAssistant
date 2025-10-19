import 'package:flutter/material.dart';

class LabeledInput extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String? hint;
  const LabeledInput({required this.label, required this.controller, this.hint});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: OutlineInputBorder(),
        ),
      ),
    );
  }
}
