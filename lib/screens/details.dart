import 'package:material_ui/material_ui.dart';
import 'package:recipe_exercise/models/Meal.dart';
import 'package:recipe_exercise/services/MealService.dart';
import 'package:recipe_exercise/widgets/DetailData.dart';
import 'package:recipe_exercise/widgets/DetailImage.dart';
import 'package:recipe_exercise/widgets/RecipeAppBar.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailsPage extends StatefulWidget {
  const DetailsPage({super.key, required this.title});
  final String title;
  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  late Meal meal;
  bool _isLoading = true;
  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if(!_isInitialized){
      meal = ModalRoute.of(context)!.settings.arguments as Meal;
      _isInitialized = true;
      _loadMealDetails();
    }
  }

  Future<void> _loadMealDetails() async {
    final result = await MealService.getMealDetails(meal.id);

    if(!mounted) return;

    setState(() {
      if (result!=null){
        meal = result;
      }
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: RecipeAppBar(title: widget.title),
      body:
      _isLoading
          ? const Center(child: CircularProgressIndicator())
          :
      SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DetailImage(image: meal.img),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsetsGeometry.symmetric(horizontal: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(meal.name, style: TextStyle(fontSize: 20, fontWeight: FontWeight(700))),
                  const SizedBox(height: 10),
                  Chip(
                    label: Text(meal.category ?? 'Unknown'),
                    labelStyle: TextStyle(
                      fontSize: 12,
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                    backgroundColor: Theme.of(context).colorScheme.inversePrimary,
                    side: BorderSide.none,
                    shape: const StadiumBorder(),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                  ),
                ],
              )
            ),
            const SizedBox(height: 10),
            DetailData(id: meal.id, ingredients: meal.ingredients, measures: meal.measures, instructions: meal.instructions ?? ''),
            const SizedBox(height: 10),
            if (meal.youtube!=null && meal.youtube!.isNotEmpty)
              Container (
                margin: EdgeInsets.symmetric(horizontal: 20),
                child:
                  ListTile(
                      leading: Icon(Icons.play_circle_fill, color: Colors.red, size:30),
                      tileColor: Theme.of(context).colorScheme.inversePrimary,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12)),
                      title: Text("Watch on Youtube", textAlign: TextAlign.center, style: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight(700), fontSize: 16)),
                      trailing: Icon(Icons.open_in_new, color: Theme.of(context).colorScheme.primary, size:24),
                      onTap: () async {
                        await launchUrl(
                          Uri.parse(meal.youtube!),
                          mode: LaunchMode.externalApplication,
                        );
                      }
                  ),
              ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}


