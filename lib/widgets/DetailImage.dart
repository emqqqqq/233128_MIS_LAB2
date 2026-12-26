import 'package:material_ui/material_ui.dart';

class DetailImage extends StatelessWidget {
  final String image;
  const DetailImage({super.key, required this.image});
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 350,
      width: double.infinity,
      child: Image.network(image, fit: BoxFit.cover),
    );
  }
}