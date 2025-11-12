import 'package:flutter/material.dart';

void main() => runApp(const TogglerApp());

class TogglerApp extends StatelessWidget {
  const TogglerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: ColorTogglerScreen());
  }
}

class ColorTogglerScreen extends StatefulWidget {
  const ColorTogglerScreen({super.key});

  @override
  State<ColorTogglerScreen> createState() => _ColorTogglerScreenState();
}

class _ColorTogglerScreenState extends State<ColorTogglerScreen> {
  Color _backgroundColor = Colors.white;

  void _toggle() {
    setState(() {
      _backgroundColor = _backgroundColor == Colors.white ? Colors.blue : Colors.white;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(title: const Text('Color Toggler')),
      floatingActionButton: FloatingActionButton(
        onPressed: _toggle,
        child: const Icon(Icons.color_lens),
      ),
      body: const Center(child: Text('Tap the FAB to toggle background')),
    );
  }
}
