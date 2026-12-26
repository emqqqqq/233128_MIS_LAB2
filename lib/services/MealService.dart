import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/Meal.dart';
import '../models/MealCategory.dart';

class MealService {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  static Future<List<MealCategory>> getCategories() async {
    List<MealCategory> categoryList = [];

    final response = await http.get(Uri.parse('$baseUrl/categories.php'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      for (var item in data['categories']) {
        categoryList.add(MealCategory.fromJson(item));
      }
    }

    return categoryList;
  }

  static Future<List<Meal>> getMeals(String category) async {
    List<Meal> mealList = [];

    final response = await http.get(Uri.parse('$baseUrl/filter.php?c=$category'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      if (data['meals'] != null) {
        for (var item in data['meals']) {
          mealList.add(Meal.fromJson(item));
        }
      }
    }

    return mealList;
  }

  static Future<List<Meal>> searchMeals(String query, String category) async {
    List<Meal> mealList = [];

    final response = await http.get(Uri.parse('$baseUrl/search.php?s=${Uri.encodeComponent(query)}'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      if (data['meals'] != null) {
        for (var item in data['meals']) {
          Meal meal = Meal.fromJson(item);

          if (meal.category == category) {
            mealList.add(meal);
          }
        }
      }
    }

    return mealList;
  }

  static Future<Meal?> getMealDetails(String id) async {
    final response = await http.get(Uri.parse('$baseUrl/lookup.php?i=$id'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      if (data['meals'] != null) {
        return Meal.fromJson(data['meals'][0]);
      }
    }

    return null;
  }

  static Future<Meal?> getRandomRecipe() async {
    final response = await http.get(Uri.parse('$baseUrl/random.php'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      if (data['meals'] != null) {
        return Meal.fromJson(data['meals'][0]);
      }
    }

    return null;
  }
}