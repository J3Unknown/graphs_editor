import 'dart:math';
import 'dart:developer' as dev;

import 'package:flutter/material.dart';
import 'package:graphs_editor/data/models/graph/edge.dart';
import 'package:graphs_editor/data/models/graph/graph.dart';
import 'package:graphs_editor/data/models/graph/node.dart';
import 'package:graphs_editor/ui/core/widgets/graph_painter.dart';
import 'package:graphs_editor/utils/constants_manager.dart';

class GraphViewport extends StatefulWidget {
  const GraphViewport({super.key});

  @override
  State<GraphViewport> createState() => _GraphViewportState();
}

class _GraphViewportState extends State<GraphViewport> {
  final TransformationController transformationController = TransformationController();
  
  static final List<Node> nodes = [
    Node(Offset(100, 200), text: 'A',),
    Node(Offset(300, 300), text: 'B',),
    Node(Offset(200, 500), text: 'C',),
    Node(Offset(350, 450), text: 'D',),
    Node(Offset(250, 200), text: 'E',),
  ];

  static final List<Edge> edges = [
    Edge(nodes[0], nodes[1], text: '5', direction: EdgeDirection.forward),
    Edge(nodes[1], nodes[2], text: '10', direction: EdgeDirection.forward),
    Edge(nodes[2], nodes[3], text: '20', direction: EdgeDirection.both),
    Edge(nodes[3], nodes[1], text: '40', direction: EdgeDirection.backward),
    Edge(nodes[0], nodes[4], text: '80', direction: EdgeDirection.backward),
    Edge(nodes[1], nodes[4], text: '160', direction: EdgeDirection.both),
  ];

  final Graph graph = Graph(
    nodes, 
    edges
  );

  Node? selectedNode;
  Offset? dragOffset;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onLongPressStart: (LongPressStartDetails details){
          final worldPosition = toWorld(details.globalPosition);
          findSelectedNode(worldPosition);
          if(selectedNode != null){
            dragOffset = selectedNode!.offset - worldPosition;
          }
        },
        onLongPressMoveUpdate: (LongPressMoveUpdateDetails details){
          if(selectedNode == null) return;
          final worldPosition = toWorld(details.globalPosition);
          selectedNode!.offset = worldPosition + dragOffset!;
          setState(() {});
        },
        onLongPressEnd: (details) {
          selectedNode = null;
          dragOffset = null;
        },
        child: InteractiveViewer(
          boundaryMargin: EdgeInsets.all(double.infinity),
          transformationController: transformationController,
          constrained: false,
          maxScale: 5,
          minScale: 0.1,
          child: CustomPaint(
            size: Size(10000, 10000),
            painter: GraphPainter(graph),
          ),
        ),
      )
    );
  }

  Offset toWorld(Offset globalPosition) {
  final renderBox = context.findRenderObject() as RenderBox;

  final localPosition = renderBox.globalToLocal(globalPosition);

  final inverseMatrix = Matrix4.inverted(
    transformationController.value,
  );

  return MatrixUtils.transformPoint(
    inverseMatrix,
    localPosition,
  );
}

  void findSelectedNode(Offset pos){
    for(Node node in graph.nodes){
      final distance = sqrt(pow(node.offset.dx - pos.dx, 2) + pow(node.offset.dy - pos.dy, 2));
      if(distance <= node.radius){
        selectedNode = node;
        dev.log(selectedNode!.offset.toString());
      }
    }
  }
}