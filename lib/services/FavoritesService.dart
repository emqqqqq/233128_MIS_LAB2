import 'package:flutter/foundation.dart';
import '../models/Meal.dart';

class FavoritesService extends ChangeNotifier {

  final List<Meal> _favorites = [];

  List<Meal> get favorites => _favorites;

  bool isFavorite(Meal meal) {
    return _favorites.any((item) => item.id == meal.id);
  }

  void toggleFavorite(Meal meal) {
    if (isFavorite(meal)) {
      _favorites.removeWhere((item) => item.id == meal.id);
    } else {
      _favorites.add(meal);
    }

    notifyListeners();
  }
}