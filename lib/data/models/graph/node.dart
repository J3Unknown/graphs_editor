import 'package:flutter/widgets.dart';
import 'package:graphs_editor/utils/colors_manager.dart';
import 'package:uuid/uuid.dart';

class Node {
  static const _uuid = Uuid();

  late final String id;
  bool isSelected;
  Offset offset;
  double radius;
  Color nodeColor;
  String? text;
  bool textCentered;
  TextStyle? textStyle;
   
  Node(
    this.offset, 
    {
      String? nodeId,
      this.radius = 25, 
      this.nodeColor= ColorsManager.blue, 
      this.text, 
      this.textStyle, 
      this.textCentered = false, 
      this.isSelected = false,
    }
  ){
    if(nodeId != null){
      id = nodeId;
    } else {
      id=_uuid.v4();
    }
  }

  @override
  int get hashCode => id.hashCode;

  @override
  bool operator ==(Object other) => identical(this, other) || other is Node && other.id == id;

}