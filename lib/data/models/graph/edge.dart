import 'package:flutter/material.dart';
import 'package:graphs_editor/data/models/graph/node.dart';
import 'package:graphs_editor/utils/colors_manager.dart';
import 'package:graphs_editor/utils/constants_manager.dart';

class Edge {
  late Node a;
  late Node b;
  Color color;
  String? text;
  EdgeDirection direction;
  TextStyle? textStyle;

  Edge(this.a, this.b, {this.color = ColorsManager.white, this.text, this.textStyle, this.direction = EdgeDirection.none});
}