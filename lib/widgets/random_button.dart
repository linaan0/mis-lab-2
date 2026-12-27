import 'package:flutter/material.dart';
import '../services/api.dart';
import '../screens/recipe_screen.dart';

class RandomButton extends StatelessWidget {
  const RandomButton({super.key});

  @override
  Widget build(BuildContext context) => IconButton(
        tooltip: 'Random recipe of the day',
        icon: const Icon(Icons.casino_outlined),
        onPressed: () => Navigator.push(context,
            MaterialPageRoute(builder: (_) => RecipeScreen(load: Api.random))),
      );
}

