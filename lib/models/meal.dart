class Meal {
  final String id, name, thumb, category;

  Meal.fromJson(Map<String, dynamic> j)
      : id = j['idMeal'] ?? '',
        name = j['strMeal'] ?? '',
        thumb = j['strMealThumb'] ?? '',
        category = j['strCategory'] ?? '';

  Map<String, dynamic> toJson() => {
        'idMeal': id,
        'strMeal': name,
        'strMealThumb': thumb,
        'strCategory': category,
      };
}

