import 'package:material_ui/material_ui.dart';
import 'package:recipe_exercise/services/MealService.dart';

class RecipeAppBar extends StatelessWidget implements PreferredSizeWidget{
  final String title;

  const RecipeAppBar({super.key, required this.title});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Theme.of(context).colorScheme.primary,
      foregroundColor: Colors.white,
      centerTitle: true,
      title: Text(title),
      actions: [
        IconButton(
          icon: const Icon(Icons.shuffle),
          onPressed: () async {
            final random = await MealService.getRandomRecipe();
            if(!context.mounted || random==null) return;
            Navigator.pushNamed(context, "/details", arguments: random);
          },
        ),
        IconButton(
          icon: const Icon(Icons.favorite),
          onPressed: () {
            Navigator.pushNamed(context, "/favorites");
          },
        ),
      ],
    );
  }
}