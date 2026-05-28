import 'package:flutter/material.dart';
import 'package:graphs_editor/utils/constants_manager.dart';

sealed class Actions {
  Actions();
}

///===============================================
///=============== Nodes Actions =================
///===============================================
sealed class NodesActions extends Actions{
  late final String nodeId;
  NodesActions(this.nodeId);
}

class MoveNodeActoin extends NodesActions{
  late final Offset offset;
  MoveNodeActoin(super.nodeId,this.offset);
}

class ChangeNodeColorAction extends NodesActions{
  late final Color color;
  ChangeNodeColorAction(super.nodeID, this.color);
}

class ChangeNodeRadiusAction extends NodesActions{
  late final double radius;
  ChangeNodeRadiusAction(super.nodeId, this.radius);
}

class ChangeNodeTextPropertiesAction extends NodesActions{
  String? text;
  TextStyle? style;
  bool? textCentered;

  ChangeNodeTextPropertiesAction(super.nodeId, {this.text, this.style, this.textCentered});
}

class SelectNodeAction extends NodesActions{
  bool isSelected;
  SelectNodeAction(super.nodeId, this.isSelected);
} 

///===============================================
///=============== Edge Actions ==================
///===============================================

sealed class EdgeActoins extends Actions{
  late final String aId;
  late final String bId;
  EdgeActoins(this.aId, this.bId);
}

class ChangeEdgeDirectoinAction extends EdgeActoins{
  late final EdgeDirection direction;
  ChangeEdgeDirectoinAction(super.aId, super.bId, this.direction);
}

class ChangeEdgeTextPropertiesAction extends EdgeActoins{
  late final String text;
  late final TextStyle style;

  ChangeEdgeTextPropertiesAction(super.aId, super.bId, this.text, this.style);
}