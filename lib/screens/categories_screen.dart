import 'package:flutter/material.dart';
import '../api.dart';
import '../models.dart';
import '../widgets.dart';
import 'meals_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  String query = '';

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
            title: const Text('Recipes'), actions: const [RandomButton()]),
        body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
            child: Text('Pick a category:',
                style: Theme.of(context).textTheme.headlineMedium),
          ),
          SearchField(
              hint: 'Search categories',
              onChanged: (v) => setState(() => query = v.trim().toLowerCase())),
          Expanded(
            child: AsyncView<List<Category>>(
              load: Api.categories,
              builder: (all) {
                final list = all
                    .where((c) => c.name.toLowerCase().contains(query))
                    .toList();
                if (list.isEmpty) {
                  return const Center(child: Text('No categories found.'));
                }
                return GridView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 240,
                    mainAxisExtent: 220,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                  ),
                  itemCount: list.length,
                  itemBuilder: (context, i) => _card(context, list[i], _tints[i % _tints.length]),
                );
              },
            ),
          ),
        ]),
      );

  // Пастелните картички секогаш имаат темен текст, и во dark mode
  static const _tints = [
    Color(0xFFFFE3D6),
    Color(0xFFE3EFD9),
    Color(0xFFFFF0C9),
    Color(0xFFEADFF2),
    Color(0xFFD9ECF2),
  ];

  Widget _card(BuildContext context, Category c, Color tint) {
    final text = Theme.of(context).textTheme;
    const ink = Color(0xFF2B1D19);
    return Material(
      color: tint,
      borderRadius: BorderRadius.circular(28),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.push(context,
            MaterialPageRoute(builder: (_) => MealsScreen(category: c.name))),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(
                child: Center(child: netImage(c.thumb, fit: BoxFit.contain))),
            const SizedBox(height: 8),
            Text(c.name, style: text.titleLarge?.copyWith(color: ink)),
            Text(c.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: text.bodySmall?.copyWith(color: ink)),
          ]),
        ),
      ),
    );
  }
}
