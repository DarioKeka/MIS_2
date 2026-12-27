import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal_detail.dart';
import '../models/meal_summary.dart';

class MealApiService {
  static const String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<Category>> fetchCategories() async {
    final uri = Uri.parse('$_baseUrl/categories.php');
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to load categories (${response.statusCode})');
    }

    final Map<String, dynamic> data = jsonDecode(response.body);
    final List<dynamic>? rawCategories = data['categories'] as List<dynamic>?;

    if (rawCategories == null) {
      return [];
    }

    return rawCategories
        .map((item) => Category.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<MealSummary>> fetchMealsByCategory(String category) async {
    final uri = Uri.parse(
      '$_baseUrl/filter.php?c=${Uri.encodeQueryComponent(category)}',
    );
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to load meals for "$category" (${response.statusCode})');
    }

    final Map<String, dynamic> data = jsonDecode(response.body);
    final List<dynamic>? rawMeals = data['meals'] as List<dynamic>?;

    if (rawMeals == null) {
      return [];
    }

    return rawMeals
        .map((item) => MealSummary.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<MealSummary>> searchMealsInCategory({
    required String query,
    required String category,
  }) async {
    final trimmedQuery = query.trim();
    if (trimmedQuery.isEmpty) {
      return fetchMealsByCategory(category);
    }

    final uri = Uri.parse(
      '$_baseUrl/search.php?s=${Uri.encodeQueryComponent(trimmedQuery)}',
    );
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to search meals (${response.statusCode})');
    }

    final Map<String, dynamic> data = jsonDecode(response.body);
    final List<dynamic>? rawMeals = data['meals'] as List<dynamic>?;

    if (rawMeals == null) {
      return [];
    }

    return rawMeals
        .map((item) => item as Map<String, dynamic>)
        .where(
          (item) =>
              (item['strCategory']?.toString().toLowerCase() ?? '') ==
              category.toLowerCase(),
        )
        .map(MealSummary.fromJson)
        .toList();
  }

  Future<MealDetail> fetchMealById(String id) async {
    final uri = Uri.parse(
      '$_baseUrl/lookup.php?i=${Uri.encodeQueryComponent(id)}',
    );
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to load meal details (${response.statusCode})');
    }

    final Map<String, dynamic> data = jsonDecode(response.body);
    final List<dynamic>? rawMeals = data['meals'] as List<dynamic>?;

    if (rawMeals == null || rawMeals.isEmpty) {
      throw Exception('Meal with id "$id" not found');
    }

    return MealDetail.fromJson(rawMeals.first as Map<String, dynamic>);
  }

  Future<MealDetail> fetchRandomMeal() async {
    final uri = Uri.parse('$_baseUrl/random.php');
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to load random meal (${response.statusCode})');
    }

    final Map<String, dynamic> data = jsonDecode(response.body);
    final List<dynamic>? rawMeals = data['meals'] as List<dynamic>?;

    if (rawMeals == null || rawMeals.isEmpty) {
      throw Exception('No random meal returned');
    }

    return MealDetail.fromJson(rawMeals.first as Map<String, dynamic>);
  }
}