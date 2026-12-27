class Recipe {
  final String name, thumb, instructions, youtube;
  final List<String> ingredients;

  Recipe.fromJson(Map<String, dynamic> j)
      : name = j['strMeal'] ?? '',
        thumb = j['strMealThumb'] ?? '',
        instructions = j['strInstructions'] ?? '',
        youtube = j['strYoutube'] ?? '',
        ingredients = [
          for (var i = 1; i <= 20; i++)
            if ((j['strIngredient$i'] ?? '').toString().trim().isNotEmpty)
              '${j['strIngredient$i']} ${j['strMeasure$i'] ?? ''}'.trim()
        ];
}
