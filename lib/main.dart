import 'package:flutter/material.dart';
import 'models/meal_detail.dart';
import 'screens/categories_screen.dart';
import 'screens/category_meals_screen.dart';
import 'screens/meal_detail_screen.dart';

void main() {
  runApp(const MealDbApp());
}

class MealDbApp extends StatelessWidget {
  const MealDbApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TheMealDB Recipes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const CategoriesScreen(),
        '/meals': (context) => CategoryMealsScreen(
              categoryName:
                  ModalRoute.of(context)!.settings.arguments as String,
            ),
        '/details': (context) {
          final args = ModalRoute.of(context)!.settings.arguments;
          return args is MealDetail
              ? MealDetailScreen(initialMeal: args)
              : MealDetailScreen(mealId: args as String);
        },
      },
    );
  }
}