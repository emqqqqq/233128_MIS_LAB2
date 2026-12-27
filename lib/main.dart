import 'package:material_ui/material_ui.dart';
import 'package:recipe_exercise/screens/details.dart';
import 'package:recipe_exercise/screens/home.dart';
import 'package:recipe_exercise/screens/meals.dart';
import 'package:provider/provider.dart';
import 'package:recipe_exercise/services/FavoritesService.dart';
import 'package:recipe_exercise/screens/favorites.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:recipe_exercise/services/NotificationService.dart';
import 'package:recipe_exercise/services/FirebaseMessagingService.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await NotificationService.init();
  final allowed = await NotificationService.requestPermission();
  if (allowed) {
    FirebaseMessagingService.init();
  }
  runApp(
    ChangeNotifierProvider(
      create: (context) => FavoritesService(),
      child: const MyApp(),
    ),
  );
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
        "/favorites": (context) => const FavoritesPage(title: 'Favorites'),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}