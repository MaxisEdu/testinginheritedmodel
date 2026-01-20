import 'dart:math';

import 'package:flutter/material.dart';

enum AvailableColors { color1, color2}

final colors = <Color>[
  Colors.blue,
  Colors.red,
  Colors.yellow,
  Colors.orange,
  Colors.purple,
  Colors.cyan,
  Colors.brown,
  Colors.amber,
  Colors.deepPurple,
];

Color getRandomColor() {
  return colors[Random().nextInt(colors.length)];
}

