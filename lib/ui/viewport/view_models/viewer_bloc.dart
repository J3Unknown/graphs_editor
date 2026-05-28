import 'dart:math';
import 'dart:developer' as dev;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graphs_editor/data/models/graph/edge.dart';
import 'package:graphs_editor/data/models/graph/graph.dart';
import 'package:graphs_editor/data/models/graph/node.dart';
import 'package:graphs_editor/ui/viewport/view_models/viewer_states.dart';
import 'package:graphs_editor/utils/constants_manager.dart';

class ViewerBloc extends Cubit<ViewerStates>{
  ViewerBloc() : super(ViewerInitState());

  static ViewerBloc get(BuildContext context) => BlocProvider.of(context);

  static final List<Node> nodes = [
    Node(Offset(100, 200), text: 'A', textCentered: true),
    Node(Offset(300, 300), text: 'B', textCentered: true),
    Node(Offset(200, 500), text: 'C', textCentered: true),
    Node(Offset(350, 450), text: 'D', textCentered: true),
    Node(Offset(250, 200), text: 'E', textCentered: true),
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
  
  void selectNode(Offset pos){
    deselectNode();
    for(Node node in graph.nodes){
      final distance = sqrt(pow(node.offset.dx - pos.dx, 2) + pow(node.offset.dy - pos.dy, 2));
      if(distance <= node.radius){
        selectedNode = node;
        selectedNode!.isSelected = true;
        dev.log(selectedNode!.id);
      }
    }
    emit(ViewerChangeSelectedNodeState());
  }

  void deselectNode(){
    if(selectedNode != null)selectedNode!.isSelected = false;
    selectedNode = null;
  }
}