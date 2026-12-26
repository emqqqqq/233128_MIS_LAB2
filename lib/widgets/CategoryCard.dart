import 'package:material_ui/material_ui.dart';

import '../models/MealCategory.dart';

class CategoryCard extends StatelessWidget {
  final MealCategory category;
  const CategoryCard({super.key, required this.category});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, "/meals", arguments: category);
      },
      child: Card(
        color: Colors.white,
        elevation: 5,
        shadowColor: Colors.black.withValues(alpha: 0.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            children: [
              Expanded(child: Image.network(category.img)),
              Text(category.name, textAlign: TextAlign.start, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Text(category.description, textAlign: TextAlign.start, style: TextStyle(fontSize: 16), maxLines: 2, overflow: TextOverflow.ellipsis)
            ],
          ),
        ),
      ),
    );
  }
}