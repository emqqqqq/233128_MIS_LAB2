import 'package:material_ui/material_ui.dart';

import '../models/Meal.dart';

class MealCard extends StatelessWidget {
  final Meal meal;
  const MealCard({super.key, required this.meal});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, "/details", arguments: meal);
      },
      child: Card(
        color: Colors.white,
        elevation: 5,
        shadowColor: Colors.black.withValues(alpha: 0.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  meal.img,
                  fit: BoxFit.cover,
                  height: 200,
                  width: double.infinity,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15),
              child: Text(meal.name, textAlign: TextAlign.start, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold), maxLines: 1,),
            ),
          ],
        ),
      ),
    );
  }
}