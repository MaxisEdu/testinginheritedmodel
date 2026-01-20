import 'package:flutter/material.dart';
import 'package:testinginheritedmodel_course/available_colors_model.dart';

import 'colors.dart';

class ColorWidget extends StatelessWidget {
  const ColorWidget({super.key, required this.color});
  final AvailableColors color;

  @override
  Widget build(BuildContext context) {
    print('Building ColorWidget for: $color');

    final provider = AvailableColorsModel.of(context, color);
    final colorValue = switch (color) {
      AvailableColors.color1 => provider.color1,
      AvailableColors.color2 => provider.color2,
    };

    return Container(height: 100, color: colorValue);
  }
}
