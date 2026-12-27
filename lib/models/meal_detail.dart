class IngredientMeasure {
  final String ingredient;
  final String measure;

  const IngredientMeasure({
    required this.ingredient,
    required this.measure,
  });
}

class MealDetail {
  final String id;
  final String name;
  final String category;
  final String area;
  final String instructions;
  final String thumbnail;
  final String? youtubeUrl;
  final List<IngredientMeasure> ingredients;

  const MealDetail({
    required this.id,
    required this.name,
    required this.category,
    required this.area,
    required this.instructions,
    required this.thumbnail,
    required this.youtubeUrl,
    required this.ingredients,
  });

  factory MealDetail.fromJson(Map<String, dynamic> json) {
    final List<IngredientMeasure> parsedIngredients = [];

    for (int i = 1; i <= 20; i++) {
      final rawIngredient = json['strIngredient$i']?.toString().trim() ?? '';
      final rawMeasure = json['strMeasure$i']?.toString().trim() ?? '';

      if (rawIngredient.isNotEmpty) {
        parsedIngredients.add(
          IngredientMeasure(
            ingredient: rawIngredient,
            measure: rawMeasure,
          ),
        );
      }
    }

    final rawYoutube = json['strYoutube']?.toString().trim();
    final validYoutube =
        (rawYoutube != null && rawYoutube.isNotEmpty) ? rawYoutube : null;

    return MealDetail(
      id: json['idMeal']?.toString() ?? '',
      name: json['strMeal']?.toString() ?? '',
      category: json['strCategory']?.toString() ?? '',
      area: json['strArea']?.toString() ?? '',
      instructions: json['strInstructions']?.toString() ?? '',
      thumbnail: json['strMealThumb']?.toString() ?? '',
      youtubeUrl: validYoutube,
      ingredients: parsedIngredients,
    );
  }
}