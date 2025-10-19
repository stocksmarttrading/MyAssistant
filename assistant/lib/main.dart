import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/finance_page.dart';
import 'pages/stocks_page.dart';
import 'pages/calculators_page.dart';
import 'pages/emi_calculator_page.dart';
import 'pages/health_page.dart';
import 'pages/bmi_calculator_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Assistant App',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (ctx) => HomePage(),
        '/finance': (ctx) => FinancePage(),
        '/stocks': (ctx) => StocksPage(),
        '/calculators': (ctx) => CalculatorsPage(),
        '/emi': (ctx) => EmiCalculatorPage(),
        '/health': (ctx) => HealthPage(),
        '/bmi': (ctx) => BmiCalculatorPage(),
      },
    );
  }
}
