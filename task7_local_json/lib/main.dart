import 'dart:convert';
import 'package:flutter/material.dart';

void main() => runApp(const JsonApp());

class JsonApp extends StatelessWidget {
  const JsonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: JsonScreen());
  }
}

class JsonScreen extends StatelessWidget {
  const JsonScreen({super.key});

  final String jsonString = '[{"name":"Apple"},{"name":"Banana"},{"name":"Cherry"}]';

  @override
  Widget build(BuildContext context) {
    final List<dynamic> fruits = json.decode(jsonString);

    return Scaffold(
      appBar: AppBar(title: const Text('Fruits')),
      body: ListView.builder(
        itemCount: fruits.length,
        itemBuilder: (context, index) {
          final item = fruits[index];
          return ListTile(title: Text(item['name'] ?? 'Unknown'));
        },
      ),
    );
  }
}
