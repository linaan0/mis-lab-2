import 'package:flutter/material.dart';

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

