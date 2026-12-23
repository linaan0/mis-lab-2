class Category {
  final String name, thumb, description;

  Category.fromJson(Map<String, dynamic> j)
      : name = j['strCategory'] ?? '',
        thumb = j['strCategoryThumb'] ?? '',
        description = j['strCategoryDescription'] ?? '';
}

class Meal {
  final String id, name, thumb, category;

  Meal.fromJson(Map<String, dynamic> j)
      : id = j['idMeal'] ?? '',
        name = j['strMeal'] ?? '',
        thumb = j['strMealThumb'] ?? '',
        category = j['strCategory'] ?? '';
}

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
