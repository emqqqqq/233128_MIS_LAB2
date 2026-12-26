import 'package:material_ui/material_ui.dart';
import 'package:recipe_exercise/models/MealCategory.dart';
import 'package:recipe_exercise/services/MealService.dart';
import 'package:recipe_exercise/widgets/RecipeAppBar.dart';
import 'package:recipe_exercise/widgets/SearchInput.dart';
import '../widgets/MealGrid.dart';
import '../models/Meal.dart';

class MealsPage extends StatefulWidget {
  const MealsPage({super.key, required this.title});
  final String title;
  @override
  State<MealsPage> createState() => _MealsPageState();
}

class _MealsPageState extends State<MealsPage> {
  List<Meal> _meal = [];
  late MealCategory category;
  bool _isLoading = true;
  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if(!_isInitialized){
      category = ModalRoute.of(context)!.settings.arguments as MealCategory;
      _isInitialized = true;
      _loadMealList();
    }
  }

  Future<void> _loadMealList() async {
    List<Meal> mealList = await MealService.getMeals(category.name);

    if(!mounted) return;

    setState(() {
      _meal = mealList;
      _isLoading = false;
    });
  }

  Future<void> _searchMeals(String query) async {
    if(query.isEmpty){
      await _loadMealList();
      return;
    }

    final mealList = await MealService.searchMeals(query, category.name);

    if(!mounted) return;

    setState(() {
      _meal = mealList;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: RecipeAppBar(title: "${category.name} Recipes"),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            SearchInput(hint: 'Search recipes...', onChanged: (value){_searchMeals(value);}),
            const SizedBox(height: 15),
            Expanded(
                child: _meal.isEmpty
                    ? const Center(
                  child: Text('No recipes found'),
                )
                    : MealGrid(meal: _meal),
            )
          ],
        )
      ),
    );
  }
}

