import 'package:flutter/material.dart';

import 'package:graphs_editor/data/models/actions/actions_enums.dart'  as ae;
import 'package:graphs_editor/data/models/graph/edge.dart';
import 'package:graphs_editor/data/models/graph/node.dart';
import 'package:graphs_editor/utils/colors_manager.dart';
import 'package:graphs_editor/utils/constants_manager.dart';
import 'package:hive/hive.dart';

class ActionsTypeAdapter extends TypeAdapter<ae.Actions>{
  //?Nodes Actions
  static const int _moveNodeAction = 1; 
  static const int _changeNodeColorAction = 2; 
  static const int _changeNodeRadiusAction = 3; 
  static const int _changeNodeTextPropertiesAction = 4;
  static const int _changeNodeSelectionAction = 5;

  //?Edges Actions
  static const int _changeEdgeDirectionAction = 100;
  static const int _changeEdgeTextPropertiesAction = 101;

  @override
  ae.Actions read(BinaryReader reader) {
    final int actionType = reader.readByte();

    switch(actionType){
      case _moveNodeAction:
        return ae.MoveNodeActoin(reader.read() as Node, Offset(reader.readDouble(), reader.readDouble()), Offset(reader.readDouble(), reader.readDouble()));
      case _changeNodeColorAction:
        return ae.ChangeNodeColorAction(reader.read() as Node, Color(reader.readUint32()), Color(reader.readUint32()));
      case _changeNodeRadiusAction:
        return ae.ChangeNodeRadiusAction(reader.read() as Node, reader.readDouble(), reader.readDouble());
      case _changeNodeTextPropertiesAction:
        return ae.ChangeNodeTextPropertiesAction(reader.read() as Node,
          startText: reader.readString(),
          endText: reader.readString(),
          startTextCentered: reader.readBool(),
          endTextCentered: reader.readBool(),
          startStyle: TextStyle(
            color: Color(reader.readUint32()),
            fontSize: reader.readDouble(),
            fontWeight: FontWeight.values[(reader.readInt() ~/ 100 - 1).clamp(0, 8)]
          ),
          endStyle: TextStyle(
            color: Color(reader.readUint32()),
            fontSize: reader.readDouble(),
            fontWeight: FontWeight.values[(reader.readInt() ~/ 100 - 1).clamp(0, 8)]
          ),
        );
      case _changeNodeSelectionAction:
        return ae.SelectNodeAction(reader.read() as Node, reader.readBool(), reader.readBool());
      
      case _changeEdgeDirectionAction:
        return ae.ChangeEdgeDirectoinAction(reader.read() as Edge, EdgeDirection.values[reader.readInt()], EdgeDirection.values[reader.readInt()]);
      
      case _changeEdgeTextPropertiesAction:
        return ae.ChangeEdgeTextPropertiesAction(
          reader.read() as Edge, 
          TextStyle(
            color: Color(reader.readUint32()),
            fontSize: reader.readDouble(),
            fontWeight: FontWeight.values[(reader.readInt() ~/ 100 - 1).clamp(0, 8)]
          ),
          TextStyle(
            color: Color(reader.readUint32()),
            fontSize: reader.readDouble(),
            fontWeight: FontWeight.values[(reader.readInt() ~/ 100 - 1).clamp(0, 8)]
          ),
          reader.readString(),
          reader.readString()
        );
      default:
        throw('Unsupported Type Detected, probably and old uncleared type');
    }
  }

  @override
  int get typeId => 5;

  @override
  void write(BinaryWriter writer, ae.Actions obj) {
    switch(obj){
      case ae.MoveNodeActoin action:
        writer.writeByte(_moveNodeAction);
        writer.write(action.node);
        writer.writeDouble(obj.startOffset.dx);
        writer.writeDouble(obj.startOffset.dy);
        writer.writeDouble(obj.startOffset.dx);
        writer.writeDouble(obj.startOffset.dy);
      break;
      case ae.ChangeNodeColorAction action:
        writer.writeByte(_changeNodeColorAction);
        writer.write(action.node);
        writer.writeUint32(action.startColor.toARGB32());
        writer.writeUint32(action.endColor.toARGB32());
      break;
      case ae.ChangeNodeRadiusAction action:
        writer.writeByte(_changeNodeRadiusAction);
        writer.write(action.node);
        writer.writeDouble(action.startRadius);
        writer.writeDouble(action.endRadius);
      break;
      case ae.ChangeNodeTextPropertiesAction action:
        writer.writeByte(_changeNodeTextPropertiesAction);
        writer.write(action.node);
        writer.writeString(action.startText??'');
        writer.writeString(action.endText??'');
        writer.writeBool(action.startTextCentered??false);
        writer.writeBool(action.endTextCentered??false);
        writer.writeUint32(action.startStyle?.color?.toARGB32()??ColorsManager.black.toARGB32());
        writer.writeDouble(action.startStyle?.fontSize??18);
        writer.writeInt(action.startStyle?.fontWeight?.value??FontWeight.normal.value);
        writer.writeUint32(action.endStyle?.color?.toARGB32()??ColorsManager.black.toARGB32());
        writer.writeDouble(action.endStyle?.fontSize??18);
        writer.writeInt(action.endStyle?.fontWeight?.value??FontWeight.normal.value);
      break;
      case ae.SelectNodeAction action:
        writer.writeByte(_changeNodeSelectionAction);
        writer.write(action.node);
        writer.writeBool(action.startIsSelected);
        writer.writeBool(action.endIsSelected);
      break;

      case ae.ChangeEdgeDirectoinAction action:
        writer.writeByte(_changeEdgeDirectionAction);
        writer.write(action.edge);
        writer.writeInt(action.startDirection.index);
        writer.writeInt(action.endDirection.index);

      case ae.ChangeEdgeTextPropertiesAction action:
        writer.writeByte(_changeEdgeTextPropertiesAction);
        writer.write(action.edge);
        writer.writeUint32(action.startStyle.color?.toARGB32()??ColorsManager.black.toARGB32());
        writer.writeDouble(action.startStyle.fontSize??18);
        writer.writeInt(action.startStyle.fontWeight?.value??FontWeight.normal.value);
        writer.writeUint32(action.endStyle.color?.toARGB32()??ColorsManager.black.toARGB32());
        writer.writeDouble(action.endStyle.fontSize??18);
        writer.writeInt(action.endStyle.fontWeight?.value??FontWeight.normal.value);
        writer.writeString(action.startText);
        writer.writeString(action.endText);
      break;
    }
  }
  
}