class Category {
  final String name, thumb, description;

  Category.fromJson(Map<String, dynamic> j)
      : name = j['strCategory'] ?? '',
        thumb = j['strCategoryThumb'] ?? '',
        description = j['strCategoryDescription'] ?? '';
}

