import 'package:flutter/material.dart';
import 'screens/categories_screen.dart';
import 'screens/meal_detail_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meal App',
      debugShowCheckedModeBanner: false,
      routes: {
        "/meal": (context) {
          final id = ModalRoute.of(context)!.settings.arguments as String;
          return MealDetailScreen(id: id);
        }
      },
      home: const CategoriesScreen(),
    );
  }
}
