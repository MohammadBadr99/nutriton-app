import 'package:flutter/material.dart';
import 'package:nutrition/models/Food_Provider.dart';
import 'package:nutrition/views/details.dart';
import 'package:nutrition/views/homepage.dart';
import 'package:nutrition/views/orderCreation.dart';
import 'package:nutrition/views/orderSummary.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => FoodProvider(),
      child: const nutrition(),
    ),
  );
}

// ignore: camel_case_types
class nutrition extends StatefulWidget {
  const nutrition({super.key});

  @override
  State<nutrition> createState() => _nutritionState();
}

// ignore: camel_case_types
class _nutritionState extends State<nutrition> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // ignore: prefer_const_constructors
      home: homePage(),
      routes: {
        "screen1": (context) => const homePage(),
        "screen2": (context) => const Details(),
        "screen3": (context) => const OrderCreation(),
        "screen4": (context) => const OrderSummaryPage(),
      },
      theme: ThemeData(
        textTheme: const TextTheme(
          bodyLarge: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
            fontFamily: "Georgia",
          ),
          titleSmall: TextStyle(
            fontWeight: FontWeight.normal,
            fontSize: 14,
            color: Colors.black,
            fontFamily: "Georgia",
          ),
          bodyMedium: TextStyle(
            fontWeight: FontWeight.normal,
            fontSize: 20,
            color: Colors.white,
            fontFamily: "Georgia",
          ),
          bodySmall: TextStyle(
            fontSize: 12,
            color: Colors.grey,
            fontWeight: FontWeight.bold,
          ),
          titleLarge: TextStyle(
            fontSize: 40,
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontFamily: "Georgia",
          ),
          titleMedium: TextStyle(
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.normal,
            fontFamily: "Georgia",
          ),
          displaySmall: TextStyle(
            fontSize: 15,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
          labelSmall: TextStyle(
            fontSize: 14,
            color: Colors.white,
            fontWeight: FontWeight.normal,
            fontFamily: "Georgia",
          ),
          displayLarge: TextStyle(
            fontSize: 16,
            color: Colors.black,
            fontWeight: FontWeight.normal,
            fontFamily: "Georgia",
          ),
          displayMedium: TextStyle(
            fontSize: 16,
            color: Colors.deepOrange,
            fontWeight: FontWeight.normal,
            fontFamily: "Georgia",
          ),
        ),
      ),
    );
  }
}
