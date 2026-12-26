import 'package:material_ui/material_ui.dart';
import 'package:recipe_exercise/screens/details.dart';
import 'package:recipe_exercise/screens/home.dart';
import 'package:recipe_exercise/screens/meals.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meal Recipes',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF563875)),
      ),
      initialRoute: "/",
      routes: {
        "/": (context) => const MyHomePage(title: 'Meal Recipes'),
        "/meals": (context) => const MealsPage(title: 'Meals'),
        "/details": (context) => const DetailsPage(title: 'Recipe'),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}