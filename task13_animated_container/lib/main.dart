import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const AnimatedApp());

class AnimatedApp extends StatelessWidget {
  const AnimatedApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: AnimatedContainerScreen());
  }
}

class AnimatedContainerScreen extends StatefulWidget {
  const AnimatedContainerScreen({super.key});

  @override
  State<AnimatedContainerScreen> createState() => _AnimatedContainerScreenState();
}

class _AnimatedContainerScreenState extends State<AnimatedContainerScreen> {
  double _width = 100;
  double _height = 100;

  void _changeSize() {
    final rnd = Random();
    setState(() {
      _width = 80 + rnd.nextInt(200).toDouble();
      _height = 80 + rnd.nextInt(200).toDouble();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Animated Container')),
      body: Center(
        child: AnimatedContainer(
          width: _width,
          height: _height,
          duration: const Duration(seconds: 1),
          curve: Curves.easeInOut,
          decoration: BoxDecoration(color: Colors.orange, borderRadius: BorderRadius.circular(12)),
          alignment: Alignment.center,
          child: const Text('Tap FAB', style: TextStyle(color: Colors.white)),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _changeSize,
        child: const Icon(Icons.play_arrow),
      ),
    );
  }
}
