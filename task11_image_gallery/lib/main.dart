import 'package:flutter/material.dart';

void main() => runApp(const GalleryApp());

class GalleryApp extends StatelessWidget {
  const GalleryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: GalleryScreen());
  }
}

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final urls = [
      'https://upload.wikimedia.org/wikipedia/en/a/a0/Fr._Conceicao_Rodrigues_Institute_of_Technology_%28emblem%29.jpg',
      'https://media.licdn.com/dms/image/v2/C4D0BAQG__Rb9VXCApQ/company-logo_200_200/company-logo_200_200/0/1630542790197?e=2147483647&v=beta&t=ezGWa9w5LibXdOxXpEfL9vV62j3sYQ7Q13QxVvmbCWg',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTNZAJ9dLWyjTRmxKSi7nzoTwBp2t9WwJW0Lg&s',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Gallery')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(urls.length, (i) {
            return GestureDetector(
              onTap: () {
                final msg = 'Image ${i + 1} tapped';
                print(msg);
                // show snackbar
                ScaffoldMessenger.of(
                  // need a context that has Scaffold
                  rootNavigatorKey.currentContext ?? context,
                ).showSnackBar(SnackBar(content: Text(msg)));
              },
              child: Image.network(urls[i], width: 100, height: 100),
            );
          }),
        ),
      ),
    );
  }
}

// helper to show SnackBar from anywhere inside this file
final rootNavigatorKey = GlobalKey<NavigatorState>();
