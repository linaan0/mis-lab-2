import 'package:flutter/material.dart';
import '../services/api.dart';
import '../models/category.dart';
import '../widgets/async_view.dart';
import '../widgets/net_image.dart';
import '../widgets/random_button.dart';
import '../widgets/search_field.dart';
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
            child: Text('Choose a category:',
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
                return ListView.separated(
                  padding: const EdgeInsets.only(bottom: 24),
                  itemCount: list.length,
                  separatorBuilder: (_, __) =>
                      const Divider(height: 1, indent: 16, endIndent: 16),
                  itemBuilder: (context, i) => _row(context, list[i]),
                );
              },
            ),
          ),
        ]),
      );

  Widget _row(BuildContext context, Category c) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => MealsScreen(category: c.name))),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(12),
            ),
            child:
                netImage(c.thumb, width: 92, height: 72, fit: BoxFit.contain),
          ),
          const SizedBox(width: 14),
          Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(c.name, style: theme.textTheme.titleLarge),
              const SizedBox(height: 4),
              Text(c.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium
                      ?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            ]),
          ),
          Icon(Icons.chevron_right, color: theme.colorScheme.primary),
        ]),
      ),
    );
  }
}
