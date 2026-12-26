import 'package:material_ui/material_ui.dart';

class SearchInput extends StatelessWidget {
  final String hint;
  final ValueChanged<String> onChanged;

  const SearchInput({super.key, required this.hint, required this.onChanged,});
  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(hintText: hint, prefixIcon: Icon(Icons.search), border: OutlineInputBorder(borderRadius: BorderRadius.circular(20))),
      onChanged: onChanged,
    );
  }
}