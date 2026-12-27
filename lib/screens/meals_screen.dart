import 'dart:async';
import 'package:flutter/material.dart';
import '../services/api.dart';
import '../models/meal.dart';
import '../widgets/async_view.dart';
import '../widgets/meal_card.dart';
import '../widgets/random_button.dart';
import '../widgets/search_field.dart';

class MealsScreen extends StatefulWidget {
  final String category;
  const MealsScreen({super.key, required this.category});

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  String query = '';
  Timer? debounce;

  void onSearch(String value) {
    debounce?.cancel();
    debounce = Timer(const Duration(milliseconds: 400),
        () => setState(() => query = value.trim()));
  }

  @override
  void dispose() {
    debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
            title: Text(widget.category), actions: const [RandomButton()]),
        body: Column(children: [
          SearchField(hint: 'Search dishes', onChanged: onSearch),
          Expanded(
            child: AsyncView<List<Meal>>(
              key: ValueKey(query),
              load: () => query.isEmpty
                  ? Api.byCategory(widget.category)
                  : Api.search(query, widget.category),
              builder: (meals) => meals.isEmpty
                  ? const Center(child: Text('No dishes found.'))
                  : GridView.builder(
                      padding: const EdgeInsets.all(12),
                      gridDelegate:
                          const SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 220,
                        childAspectRatio: 0.8,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                      ),
                      itemCount: meals.length,
                      itemBuilder: (context, i) => MealCard(meals[i]),
                    ),
            ),
          ),
        ]),
      );
}
