import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ColorPickerScreen(),
    );
  }
}

class ColorPickerScreen extends StatefulWidget {
  const ColorPickerScreen({super.key});

  @override
  State<ColorPickerScreen> createState() => _ColorPickerScreenState();
}

class _ColorPickerScreenState extends State<ColorPickerScreen> {
  double red = 0;
  double green = 0;
  double blue = 0;

  @override
  void initState() {
    super.initState();
    loadSavedColor();
  }

  Future<void> loadSavedColor() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      red = prefs.getDouble('red') ?? 0;
      green = prefs.getDouble('green') ?? 0;
      blue = prefs.getDouble('blue') ?? 0;
    });
  }

  Future<void> saveColor() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('red', red);
    await prefs.setDouble('green', green);
    await prefs.setDouble('blue', blue);
  }

  String getHexColor() {
    return '#'
        '${red.toInt().toRadixString(16).padLeft(2, '0')}'
        '${green.toInt().toRadixString(16).padLeft(2, '0')}'
        '${blue.toInt().toRadixString(16).padLeft(2, '0')}'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    Color previewColor =
        Color.fromRGBO(red.toInt(), green.toInt(), blue.toInt(), 1);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab 2: Stateful Widgets'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Color Preview Box
            Container(
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(
                color: previewColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.black),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              getHexColor(),
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // Red Slider
            buildSlider(
              label: "Red",
              value: red,
              activeColor: Colors.red,
              onChanged: (value) {
                setState(() {
                  red = value;
                });
                saveColor();
              },
            ),

            // Green Slider
            buildSlider(
              label: "Green",
              value: green,
              activeColor: Colors.green,
              onChanged: (value) {
                setState(() {
                  green = value;
                });
                saveColor();
              },
            ),

            // Blue Slider
            buildSlider(
              label: "Blue",
              value: blue,
              activeColor: Colors.blue,
              onChanged: (value) {
                setState(() {
                  blue = value;
                });
                saveColor();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget buildSlider({
    required String label,
    required double value,
    required Color activeColor,
    required Function(double) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('$label: ${value.toInt()}'),
        Slider(
          min: 0,
          max: 255,
          divisions: 255,
          value: value,
          activeColor: activeColor,
          onChanged: onChanged,
        ),
      ],
    );
  }
}