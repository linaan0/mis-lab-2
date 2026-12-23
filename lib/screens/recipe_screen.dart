import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models.dart';
import '../widgets.dart';

class RecipeScreen extends StatelessWidget {
  final Future<Recipe> Function() load;
  const RecipeScreen({super.key, required this.load});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Recipe')),
        body: AsyncView<Recipe>(load: load, builder: (r) => _body(context, r)),
      );

  Widget _body(BuildContext context, Recipe r) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    // Ги отстрануваме празните редови и насловите од типот "STEP 1"
    final marker = RegExp(r'^(step\s*)?\d+[.)]?$', caseSensitive: false);
    final steps = r.instructions
        .split('\n')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty && !marker.hasMatch(s))
        .toList();

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 700),
        child: ListView(padding: const EdgeInsets.all(16), children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: AspectRatio(aspectRatio: 4 / 3, child: netImage(r.thumb)),
          ),
          const SizedBox(height: 20),
          Text(r.name, style: theme.textTheme.headlineMedium),
          if (r.youtube.isNotEmpty) ...[
            const SizedBox(height: 12),
            FilledButton.icon(
              icon: const Icon(Icons.play_arrow),
              label: const Text('Watch on YouTube'),
              onPressed: () => launchUrl(Uri.parse(r.youtube),
                  mode: LaunchMode.externalApplication),
            ),
          ],
          const SizedBox(height: 24),
          Text('Ingredients', style: theme.textTheme.titleLarge),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
            decoration: BoxDecoration(
              color: colors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(children: [
              for (final ingredient in r.ingredients)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(children: [
                    Icon(Icons.circle, size: 8, color: colors.primary),
                    const SizedBox(width: 14),
                    Expanded(child: Text(ingredient)),
                  ]),
                ),
            ]),
          ),
          const SizedBox(height: 24),
          Text('Method', style: theme.textTheme.titleLarge),
          const SizedBox(height: 12),
          for (var i = 0; i < steps.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(radius: 14, child: Text('${i + 1}')),
                    const SizedBox(width: 12),
                    Expanded(
                        child: Text(steps[i],
                            style: theme.textTheme.bodyLarge
                                ?.copyWith(height: 1.5))),
                  ]),
            ),
        ]),
      ),
    );
  }
}
