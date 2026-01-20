import 'package:flutter/material.dart';

import 'colors.dart';

class AvailableColorsModel extends InheritedModel<AvailableColors> {
  final Color color1;
  final Color color2;

  const AvailableColorsModel({
    super.key,
    required super.child,
    required this.color1,
    required this.color2,
  });

  static AvailableColorsModel of(BuildContext c, AvailableColors a) =>
      InheritedModel.inheritFrom<AvailableColorsModel>(c, aspect: a)!;

  @override
  bool updateShouldNotify(AvailableColorsModel oldWidget) {
    return color1 != oldWidget.color1 || color2 != oldWidget.color2;
  }

  @override
  bool updateShouldNotifyDependent(
    AvailableColorsModel oldWidget,
    Set<AvailableColors> dependencies,
  ) {
    if (dependencies.contains(AvailableColors.color1) &&
        color1 != oldWidget.color1) {
      return true;
    }
    if (dependencies.contains(AvailableColors.color2) &&
        color2 != oldWidget.color2) {
      return true;
    }

    return false;
  }
}
