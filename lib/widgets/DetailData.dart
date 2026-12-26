import 'package:material_ui/material_ui.dart';

class DetailData extends StatelessWidget {
  final String id;
  final List<String> ingredients;
  final List<String> measures;
  final String? instructions;
  const DetailData({super.key, required this.id, required this.ingredients, required this.measures, required this.instructions});
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children:[
            _infoBox('Ingredients',[
              for(int i =0; i<ingredients.length; i++)
                Text('${measures[i]} ${ingredients[i]}', style: const TextStyle(fontSize: 18))
              ]
            ),
            const SizedBox(height: 16),
            if(instructions != null)
              _infoBox('Instructions', [Text(instructions!, style: const TextStyle(fontSize: 18))]),
          ]
        ),
      )
    );
  }
}

Widget _infoBox(String label, List<Widget> content) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),
      Container(
        width: double.infinity,
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          border: Border.all(
            color: Colors.grey.shade500,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children:content,
        )
      )
    ]
  );
}