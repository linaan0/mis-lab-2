import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../screens/recipe_screen.dart';
import '../services/api.dart';
import 'net_image.dart';

class MealCard extends StatelessWidget {
  final Meal meal;
  MealCard(this.meal) : super(key: ValueKey(meal.id));

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.surfaceContainerLow,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      child: InkWell(
        onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => RecipeScreen(load: () => Api.lookup(meal.id)))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Expanded(child: netImage(meal.thumb)),
          SizedBox(
            height: 64,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Text(meal.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleSmall
                      ?.copyWith(fontWeight: FontWeight.w700)),
            ),
          ),
        ]),
      ),
    );
  }
}
