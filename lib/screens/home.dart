import 'package:material_ui/material_ui.dart';
import 'package:recipe_exercise/widgets/RecipeAppBar.dart';
import 'package:recipe_exercise/widgets/SearchInput.dart';
import '../widgets/CategoryGrid.dart';
import '../models/MealCategory.dart';
import '../services/MealService.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late final List<MealCategory> _category;
  bool _isLoading = true;
  String _searchQuery = '';

  Future<void> _loadCategoryList() async {
    final categoryList = await MealService.getCategories();

    if(!mounted) return;

    setState(() {
      _category = categoryList;
      _isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    _loadCategoryList();
  }

  @override
  Widget build(BuildContext context) {
    final filteredCategories = _isLoading ? <MealCategory>[] : _category.where((category)=> category.name.toLowerCase().contains(_searchQuery.toLowerCase())).toList();
    return Scaffold(
      appBar: RecipeAppBar(title: widget.title),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            SearchInput(hint: 'Search category...', onChanged: (value) {
              setState(() {
                _searchQuery = value;
              });
            }),
            const SizedBox(height: 15),
            Expanded(
              child:  filteredCategories.isEmpty ? const Center(child: Text('No categories found')) : CategoryGrid(category: filteredCategories),
            )
          ]
        ),
      ),
    );
  }
}

