import 'package:flutter/material.dart';
import 'package:graphs_editor/ui/viewport/widgets/graph_viewport.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Graphs Editor',
      debugShowCheckedModeBanner: false,
      home: const GraphViewport(),
    );
  }
}