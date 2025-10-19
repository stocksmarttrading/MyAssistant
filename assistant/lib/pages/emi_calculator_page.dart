import 'package:flutter/material.dart';
import '../widgets/labeled_input.dart';
import '../utils/emi_calculator.dart';

class EmiCalculatorPage extends StatefulWidget {
  // ...existing code...
  @override
  _EmiCalculatorPageState createState() => _EmiCalculatorPageState();
}

class _EmiCalculatorPageState extends State<EmiCalculatorPage> {
  final _amountCtrl = TextEditingController();
  final _rateCtrl = TextEditingController();
  final _tenureCtrl = TextEditingController();
  String _tenureUnit = 'Years';
  String _error = '';
  EmiResult? _result;

  @override
  void initState() {
    super.initState();
    _amountCtrl.addListener(_recompute);
    _rateCtrl.addListener(_recompute);
    _tenureCtrl.addListener(_recompute);
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    _rateCtrl.dispose();
    _tenureCtrl.dispose();
    super.dispose();
  }

  void _recompute() {
    final a = double.tryParse(_amountCtrl.text);
    final r = double.tryParse(_rateCtrl.text);
    final t = double.tryParse(_tenureCtrl.text);
    if (a == null || r == null || t == null) {
      setState(() {
        _error = 'Enter numeric values for all fields';
        _result = null;
      });
      return;
    }
    setState(() {
      _error = '';
      final months = _tenureUnit == 'Years' ? (t * 12).round() : t.round();
      _result = EmiCalculator.calculate(P: a, annualRatePercent: r, nMonths: months);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('EMI Calculator')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            LabeledInput(label: 'Loan Amount', controller: _amountCtrl, hint: 'e.g. 500000'),
            LabeledInput(label: 'Annual Interest Rate (%)', controller: _rateCtrl, hint: 'e.g. 7.5'),
            Row(
              children: [
                Expanded(child: LabeledInput(label: 'Tenure', controller: _tenureCtrl, hint: 'number')),
                SizedBox(width: 8),
                DropdownButton<String>(
                  value: _tenureUnit,
                  items: ['Years', 'Months'].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                  onChanged: (v) {
                    if (v == null) return;
                    setState(() {
                      _tenureUnit = v;
                      _recompute();
                    });
                  },
                )
              ],
            ),
            SizedBox(height: 12),
            if (_error.isNotEmpty) Text(_error, style: TextStyle(color: Colors.red)),
            if (_result != null) ...[
              Card(
                child: ListTile(
                  title: Text('EMI: ₹${_result!.emi.toStringAsFixed(2)} /month'),
                  subtitle: Text('Total Interest: ₹${_result!.totalInterest.toStringAsFixed(2)}\nTotal Payment: ₹${_result!.totalPayment.toStringAsFixed(2)}'),
                ),
              ),
              SizedBox(height: 12),
              Text('Repayment Schedule', style: TextStyle(fontWeight: FontWeight.bold)),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(columns: [
                  DataColumn(label: Text('Month')),
                  DataColumn(label: Text('Beginning')),
                  DataColumn(label: Text('EMI')),
                  DataColumn(label: Text('Principal')),
                  DataColumn(label: Text('Interest')),
                  DataColumn(label: Text('Ending')),
                ], rows: _result!.schedule.map((row) {
                  return DataRow(cells: [
                    DataCell(Text('${row.month}')),
                    DataCell(Text(row.beginning.toStringAsFixed(2))),
                    DataCell(Text(row.emi.toStringAsFixed(2))),
                    DataCell(Text(row.principal.toStringAsFixed(2))),
                    DataCell(Text(row.interest.toStringAsFixed(2))),
                    DataCell(Text(row.ending.toStringAsFixed(2))),
                  ]);
                }).toList()),
              )
            ],
          ],
        ),
      ),
    );
  }
}