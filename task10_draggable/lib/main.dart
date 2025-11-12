import 'package:flutter/material.dart';

void main() => runApp(const DragApp());

class DragApp extends StatelessWidget {
  const DragApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DragScreen(),
    );
  }
}

class DragScreen extends StatefulWidget {
  const DragScreen({super.key});

  @override
  State<DragScreen> createState() => _DragScreenState();
}

class _DragScreenState extends State<DragScreen> {
  Color targetColor = Colors.grey.shade200;
  String targetText = 'Drop Here';
  bool isDropped = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade50,
      appBar: AppBar(
        title: const Text('Drag & Drop Demo'),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        elevation: 2,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ---- Draggable ----
              Draggable<String>(
                data: 'box',
                feedback: Material(
                  color: Colors.transparent,
                  child: _buildDraggableBox(
                    color: Colors.indigoAccent,
                    text: 'Dragging...',
                    elevation: 12,
                  ),
                ),
                childWhenDragging: _buildDraggableBox(
                  color: Colors.indigo.withOpacity(0.3),
                  text: 'Drag me',
                  elevation: 0,
                ),
                child: _buildDraggableBox(
                  color: Colors.indigo,
                  text: 'Drag me',
                ),
              ),
              const SizedBox(height: 50),

              // ---- Drag Target ----
              DragTarget<String>(
                onWillAccept: (data) => true,
                onAccept: (data) {
                  setState(() {
                    isDropped = true;
                    targetColor = Colors.green.shade400;
                    targetText = 'Dropped Successfully!';
                  });
                },
                builder: (context, candidateData, rejectedData) {
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeOut,
                    width: 250,
                    height: 150,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: targetColor,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        if (candidateData.isNotEmpty)
                          const BoxShadow(
                            color: Colors.greenAccent,
                            blurRadius: 10,
                            spreadRadius: 2,
                          )
                      ],
                    ),
                    child: Text(
                      targetText,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 30),

              // ---- Reset Button ----
              if (isDropped)
                ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      isDropped = false;
                      targetColor = Colors.grey.shade200;
                      targetText = 'Drop Here';
                    });
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text("Reset"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDraggableBox({
    required Color color,
    required String text,
    double elevation = 6,
  }) {
    return Material(
      elevation: elevation,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 120,
        height: 120,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
