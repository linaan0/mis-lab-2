import 'package:flutter/material.dart';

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
