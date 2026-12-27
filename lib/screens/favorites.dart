import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:recipe_exercise/widgets/RecipeAppBar.dart';
import '../services/FavoritesService.dart';
import '../widgets/MealGrid.dart';

class FavoritesPage extends StatelessWidget {
  final String title;

  const FavoritesPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoritesService>();

    return Scaffold(
      appBar: RecipeAppBar(title: title),
      body: favorites.favorites.isEmpty
          ? const Center(
        child: Text('No favorite recipes yet'),
      )
          : Padding(
        padding: EdgeInsets.all(12),
        child: (MealGrid(meal: favorites.favorites)))
    );
  }
}