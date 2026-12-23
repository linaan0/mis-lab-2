import 'package:flutter/material.dart';
import 'api.dart';
import 'screens/recipe_screen.dart';

/// Loading, грешка со повторен обид и приказ на податоци.
class AsyncView<T> extends StatefulWidget {
  final Future<T> Function() load;
  final Widget Function(T data) builder;
  const AsyncView({super.key, required this.load, required this.builder});

  @override
  State<AsyncView<T>> createState() => _AsyncViewState<T>();
}

class _AsyncViewState<T> extends State<AsyncView<T>> {
  late Future<T> future = widget.load();

  @override
  Widget build(BuildContext context) => FutureBuilder<T>(
        future: future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                const Text('Couldn’t load. Check your connection.'),
                const SizedBox(height: 8),
                FilledButton(
                  onPressed: () => setState(() {
                    future = widget.load();
                  }),
                  child: const Text('Try again'),
                ),
              ]),
            );
          }
          return widget.builder(snap.data as T);
        },
      );
}

class SearchField extends StatelessWidget {
  final String hint;
  final ValueChanged<String> onChanged;
  const SearchField({super.key, required this.hint, required this.onChanged});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
        child: TextField(
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Theme.of(context).colorScheme.surfaceContainerHighest,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      );
}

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

Widget netImage(String url, {double? width, double? height, BoxFit fit = BoxFit.cover}) =>
    Image.network(
      url,
      width: width,
      height: height,
      fit: fit,
      frameBuilder: (_, child, frame, sync) => sync
          ? child
          : AnimatedOpacity(
              opacity: frame == null ? 0 : 1,
              duration: const Duration(milliseconds: 300),
              child: child),
      errorBuilder: (_, __, ___) => SizedBox(
          width: width,
          height: height,
          child: const Icon(Icons.broken_image)),
    );
