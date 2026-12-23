import 'dart:async';
import 'package:flutter/material.dart';
import '../api.dart';
import '../models.dart';
import '../widgets.dart';
import 'recipe_screen.dart';

class MealsScreen extends StatefulWidget {
  final String category;
  const MealsScreen({super.key, required this.category});

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  String query = '';
  Timer? debounce;

  // Чекаме корисникот да заврши со пишување пред да повикаме API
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
                      itemBuilder: (context, i) => _tile(context, meals[i]),
                    ),
            ),
          ),
        ]),
      );

  Widget _tile(BuildContext context, Meal m) => ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(fit: StackFit.expand, children: [
          netImage(m.thumb),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.center,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black87],
              ),
            ),
          ),
          Positioned(
            left: 12,
            right: 12,
            bottom: 12,
            child: Text(m.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(color: Colors.white)),
          ),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) =>
                          RecipeScreen(load: () => Api.lookup(m.id)))),
            ),
          ),
        ]),
      );
}
