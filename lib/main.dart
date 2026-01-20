import 'package:flutter/material.dart';
import 'package:testinginheritedmodel_course/available_colors_model.dart';
import 'package:testinginheritedmodel_course/color_widget.dart';
import 'package:testinginheritedmodel_course/colors.dart';

void main() {
  runApp(
    MaterialApp(
      title: 'Flutter App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    ),
  );
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Color _color1 = Colors.yellow;
  Color _color2 = Colors.pink;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('InheritedModel Demo')),
      body: AvailableColorsModel(
        color1: _color1,
        color2: _color2,
        child: Column(
          children: [
            Row(
              children: [
                TextButton(
                  onPressed: () => setState(() => _color1 = getRandomColor()),
                  child: const Text("Change color1"),
                ),
                TextButton(
                  onPressed: () => setState(() => _color2 = getRandomColor()),
                  child: const Text("Change color2"),
                ),
              ],
            ),
            const ColorWidget(color: AvailableColors.color1),
            const ColorWidget(color: AvailableColors.color2),
          ],
        ),
      ),
    );
  }
}