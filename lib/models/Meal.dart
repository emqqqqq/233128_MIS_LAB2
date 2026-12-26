class Meal {
  String id;
  String name;
  String img;
  String? category;
  String? area;
  String? country;
  String? instructions;
  String? youtube;
  List<String> ingredients;
  List<String> measures;

  Meal({
    required this.id,
    required this.name,
    required this.img,
    this.category,
    this.area,
    this.country,
    this.instructions,
    this.youtube,
    this.ingredients = const [],
    this.measures = const [],
  });

  Meal.fromJson(Map<String, dynamic> data)
      : id = data['idMeal'],
        name = data['strMeal'],
        img = data['strMealThumb'],
        category = data['strCategory'],
        area = data['strArea'],
        country = data['strCountry'],
        instructions = data['strInstructions'],
        youtube = data['strYoutube'],
        ingredients = [],
        measures = [] {
    for (int i = 1; i <= 20; i++) {
      final ingredient = data['strIngredient$i'];
      final measure = data['strMeasure$i'];

      if (ingredient != null && ingredient.trim().isNotEmpty) {
        ingredients.add(ingredient);
        measures.add(measure ?? '');
      }
    }
  }

  Map<String, dynamic> toJson() => {
    'idMeal': id,
    'strMeal': name,
    'strMealThumb': img,
    'strCategory': category,
    'strArea': area,
    'strCountry': country,
    'strInstructions': instructions,
    'strYoutube': youtube,
    for (int i = 0; i < ingredients.length; i++)
      'strIngredient${i + 1}': ingredients[i],
    for (int i = 0; i < measures.length; i++)
      'strMeasure${i + 1}': measures[i],
  };
}