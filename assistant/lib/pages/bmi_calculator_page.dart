import 'package:flutter/material.dart';
import '../widgets/labeled_input.dart';

class BmiCalculatorPage extends StatefulWidget {
  @override
  _BmiCalculatorPageState createState() => _BmiCalculatorPageState();
}

class _BmiCalculatorPageState extends State<BmiCalculatorPage> {
  final _weightCtrl = TextEditingController();
  final _heightCtrl = TextEditingController(); // in cm
  String _result = '';

  @override
  void initState() {
    super.initState();
    _weightCtrl.addListener(_compute);
    _heightCtrl.addListener(_compute);
  }

  @override
  void dispose() {
    _weightCtrl.dispose();
    _heightCtrl.dispose();
    super.dispose();
  }

  void _compute() {
    final w = double.tryParse(_weightCtrl.text);
    final hcm = double.tryParse(_heightCtrl.text);
    if (w == null || hcm == null || hcm <= 0) {
      setState(() => _result = '');
      return;
    }
    final h = hcm / 100.0;
    final bmi = w / (h * h);
    String cat;
    if (bmi < 18.5) cat = 'Underweight';
    else if (bmi < 25) cat = 'Normal';
    else if (bmi < 30) cat = 'Overweight';
    else cat = 'Obese';
    setState(() => _result = 'BMI: ${bmi.toStringAsFixed(2)} ($cat)');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BMI Calculator')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            LabeledInput(label: 'Weight (kg)', controller: _weightCtrl, hint: 'e.g. 70'),
            LabeledInput(label: 'Height (cm)', controller: _heightCtrl, hint: 'e.g. 170'),
            SizedBox(height: 12),
            if (_result.isNotEmpty) Card(child: Padding(padding: EdgeInsets.all(12), child: Text(_result))),
          ],
        ),
      ),
    );
  }
}