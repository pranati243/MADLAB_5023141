import 'package:flutter/material.dart';

void main() => runApp(const RowButtonsApp());

class RowButtonsApp extends StatelessWidget {
  const RowButtonsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Row Example',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      home: const RowButtonsScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class RowButtonsScreen extends StatelessWidget {
  const RowButtonsScreen({super.key});

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Actions'),
        centerTitle: true,
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton.icon(
              icon: const Icon(Icons.call),
              label: const Text('Call'),
              onPressed: () => _showSnackBar(context, 'Calling...'),
            ),
            ElevatedButton.icon(
              icon: const Icon(Icons.message),
              label: const Text('Message'),
              onPressed: () => _showSnackBar(context, 'Messaging...'),
            ),
            ElevatedButton.icon(
              icon: const Icon(Icons.email),
              label: const Text('Email'),
              onPressed: () => _showSnackBar(context, 'Opening Email...'),
            ),
          ],
        ),
      ),
    );
  }
}
