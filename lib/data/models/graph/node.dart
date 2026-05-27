import 'package:flutter/widgets.dart';
import 'package:graphs_editor/utils/colors_manager.dart';

class Node {
  late String id;
  Offset offset;
  double radius;
  Color nodeColor;
  String? text;
  bool textCentered;
  TextStyle? textStyle;
   

  Node(this.offset, {this.radius = 25, this.nodeColor= ColorsManager.blue, this.text, this.textStyle, this.textCentered = true}){
    id = DateTime.now().millisecondsSinceEpoch.toString();
  }
}