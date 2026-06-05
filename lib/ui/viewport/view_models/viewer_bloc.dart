import 'dart:math';
import 'dart:developer' as dev;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graphs_editor/data/models/graph/edge.dart';
import 'package:graphs_editor/data/models/graph/node.dart';
import 'package:graphs_editor/data/repositories/project_repo.dart';
import 'package:graphs_editor/ui/viewport/view_models/viewer_states.dart';

class ViewerBloc extends Cubit<ViewerStates>{
  ViewerBloc() : super(ViewerInitState());

  static ViewerBloc get(BuildContext context) => BlocProvider.of(context);

  Node? selectedNode;
  Edge? selectedEdge;
  
  void selectNode(Offset pos){
    if(ProjectRepo.project.graph == null)return;
    deselectNode();
    for(Node node in ProjectRepo.project.graph!.nodes){
      final distance = sqrt(pow(node.offset.dx - pos.dx, 2) + pow(node.offset.dy - pos.dy, 2));
      if(distance <= node.radius){
        selectedNode = node;
        selectedNode!.isSelected = true;
        dev.log(selectedNode!.id);
      }
    }
    emit(ViewerChangeSelectedNodeState());
  }

  @override
  Future<void> close() {
    if(ProjectRepo.project.graph !=null){
      for(Node node in ProjectRepo.project.graph!.nodes){
        node.isSelected = false;
      }

      for(Edge edge in ProjectRepo.project.graph!.edges){
        edge.isSelected = false;
      }

    }

    return super.close();
  }


  void handleSelection(Offset worldPos) {
    selectNode(worldPos);

    if (selectedNode != null) {
      selectedEdge = null;
      return;
    }

    findSelectedEdge(worldPos);
  }

  void findSelectedEdge(Offset worldPos) {
    if(ProjectRepo.project.graph == null)return;
    selectedEdge = null;

    for (final edge in ProjectRepo.project.graph!.edges) {
      final a = edge.a.offset;
      final b = edge.b.offset;

      if (isPointNearEdge(p: worldPos, a: a, b: b)) {
        selectedEdge = edge;
        break;
      }
    }
  }

  bool isPointNearEdge({
    required Offset p,
    required Offset a,
    required Offset b,
    double threshold = 8,
  }) {
    final dx = b.dx - a.dx;
    final dy = b.dy - a.dy;

    final lengthSquared = dx * dx + dy * dy;
    if (lengthSquared == 0) return false;

    final t = ((p.dx - a.dx) * dx + (p.dy - a.dy) * dy) / lengthSquared;

    final clampedT = t.clamp(0.0, 1.0);

    final closestPoint = Offset(
      a.dx + clampedT * dx,
      a.dy + clampedT * dy,
    );

    final dist = (p - closestPoint).distance;

    return dist <= threshold;
  }

  void deselectNode(){
    if(selectedNode != null)selectedNode!.isSelected = false;
    selectedNode = null;
  }
}