import 'dart:convert';
import 'package:http/http.dart' as http;
import 'models.dart';

class Api {
  static Future<List<Map<String, dynamic>>> _get(
      String file, String key, [Map<String, String>? params]) async {
    final uri = Uri.https('www.themealdb.com', '/api/json/v1/1/$file', params);
    final res = await http.get(uri).timeout(const Duration(seconds: 10));
    if (res.statusCode != 200) throw Exception('HTTP ${res.statusCode}');
    // API враќа null кога нема резултати
    final list = jsonDecode(res.body)[key] as List? ?? [];
    return list.cast<Map<String, dynamic>>();
  }

  static Future<List<Category>> categories() async =>
      (await _get('categories.php', 'categories'))
          .map(Category.fromJson)
          .toList();

  static Future<List<Meal>> byCategory(String c) async =>
      (await _get('filter.php', 'meals', {'c': c})).map(Meal.fromJson).toList();

  // search.php пребарува низ сите јадења, па филтрираме по категорија
  static Future<List<Meal>> search(String query, String category) async =>
      (await _get('search.php', 'meals', {'s': query}))
          .map(Meal.fromJson)
          .where((m) => m.category == category)
          .toList();

  static Future<Recipe> lookup(String id) async =>
      Recipe.fromJson((await _get('lookup.php', 'meals', {'i': id})).first);

  static Future<Recipe> random() async =>
      Recipe.fromJson((await _get('random.php', 'meals')).first);
}
