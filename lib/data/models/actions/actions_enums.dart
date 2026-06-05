import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:graphs_editor/data/models/graph/edge.dart';
import 'package:graphs_editor/data/models/graph/node.dart';
import 'package:graphs_editor/utils/constants_manager.dart';

sealed class Actions {
  Actions();
  void apply(double progress);
  void complete();
  void reverse();
}

///===============================================
///=============== Nodes Actions =================
///===============================================
sealed class NodesActions extends Actions{
  late final Node node;
  NodesActions(this.node);
}

class MoveNodeActoin extends NodesActions{
  late final Offset startOffset;
  late final Offset endOffset;
  MoveNodeActoin(super.node, this.startOffset, this.endOffset);
  
  @override
  void apply(double progress) => super.node.offset = Offset.lerp(startOffset, endOffset, progress)??super.node.offset;
  
  
  @override
  void reverse() => super.node.offset = startOffset;
  
  @override
  void complete() => super.node.offset =  endOffset; 
  
}

class ChangeNodeColorAction extends NodesActions{
  late final Color startColor;
  late final Color endColor;
  ChangeNodeColorAction(super.node, this.startColor, this.endColor);
  
  @override
  void apply(double progress) => super.node.nodeColor = Color.lerp(startColor, endColor, progress)??super.node.nodeColor;
  
  @override
  void complete() => super.node.nodeColor = endColor;
  
  @override
  void reverse() => super.node.nodeColor = startColor;
}

class ChangeNodeRadiusAction extends NodesActions{
  late final double startRadius;
  late final double endRadius;
  ChangeNodeRadiusAction(super.node, this.startRadius, this.endRadius);
  
  @override
  void apply(double progress) => lerpDouble(startRadius, endRadius, progress)??super.node.radius;
  
  @override
  void complete() => super.node.radius = endRadius;
  
  @override
  void reverse() => super.node.radius = startRadius;
}

class ChangeNodeTextPropertiesAction extends NodesActions{
  String? startText;
  String? endText;
  TextStyle? startStyle;
  TextStyle? endStyle;
  bool? startTextCentered;
  bool? endTextCentered;

  ChangeNodeTextPropertiesAction(super.node, {this.startText, this.endText, this.startStyle, this.endStyle, this.startTextCentered, this.endTextCentered});
  
  @override
  void apply(double progress) {
    if(node.text != endText)super.node.text = endText;
    if(endStyle != node.textStyle)super.node.textStyle = endStyle;
    if(endTextCentered != node.textCentered) super.node.textCentered = endTextCentered??false;
  }
  
  @override
  void complete() {
    super.node.text = endText;
    super.node.textStyle = endStyle;
    super.node.textCentered = endTextCentered??false;
  }
  
  @override
  void reverse() {
    super.node.text = startText;
    super.node.textStyle = startStyle;
    super.node.textCentered = startTextCentered??false;
  }
}

class SelectNodeAction extends NodesActions{
  bool startIsSelected;
  bool endIsSelected;
  SelectNodeAction(super.node, this.startIsSelected, this.endIsSelected);
  
  @override
  void apply(double progress) => node.isSelected = endIsSelected;
  
  @override
  void complete() => node.isSelected = endIsSelected;
  
  @override
  void reverse() => node.isSelected = startIsSelected;
} 

///===============================================
///=============== Edge Actions ==================
///===============================================

sealed class EdgeActoins extends Actions{
  late final Edge edge;
  EdgeActoins(this.edge);
}

class ChangeEdgeDirectoinAction extends EdgeActoins{
  late final EdgeDirection startDirection;
  late final EdgeDirection endDirection;
  ChangeEdgeDirectoinAction(super.edge, this.startDirection, this.endDirection);
  
  @override
  void apply(double progress) => super.edge.direction = endDirection;
  
  @override
  void complete() => super.edge.direction = endDirection;
  
  @override
  void reverse() => super.edge.direction = startDirection;
}

class ChangeEdgeTextPropertiesAction extends EdgeActoins{
  late final String startText;
  late final String endText;
  late final TextStyle startStyle;
  late final TextStyle endStyle;

  ChangeEdgeTextPropertiesAction(super.edge, this.startStyle, this.endStyle, this.startText, this.endText);
  
  @override
  void apply(double progress) {
    super.edge.text = endText;
    super.edge.textStyle = endStyle;
  }
  
  @override
  void complete() {
    super.edge.text = endText;
    super.edge.textStyle = endStyle;
  }
  
  @override
  void reverse() {
    super.edge.text = startText;
    super.edge.textStyle = startStyle;
  }
}