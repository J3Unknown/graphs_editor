import 'package:flutter/material.dart';
import 'package:graphs_editor/data/models/project/project.dart';
import 'package:graphs_editor/ui/editor/view_models/editor_cubit.dart';
import 'package:graphs_editor/ui/viewport/view_models/viewer_bloc.dart';
import 'package:graphs_editor/ui/viewport/widgets/graph_viewport.dart';

class EditorScreen extends StatefulWidget {
  const EditorScreen({super.key, required this.project});
  final Project project;
  @override
  State<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends State<EditorScreen> {
  late final ViewerBloc viewerCubit;
  late final EditorCubit editorCubit;
  @override
  void initState() {
    super.initState();
    viewerCubit = ViewerBloc.get(context);
    editorCubit = EditorCubit.get(context);
    viewerCubit.graph = widget.project.graph;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Editor Screen',),
      ),
      body: Stack(
        children: [
          GraphViewport(),
        ],
      ),
    );
  }
}