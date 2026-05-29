import 'package:flutter/material.dart';

import 'package:graphs_editor/data/models/actions/actions_enums.dart'  as ae;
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
        return ae.MoveNodeActoin(reader.readString(), Offset(reader.readDouble(), reader.readDouble()));
      case _changeNodeColorAction:
        return ae.ChangeNodeColorAction(reader.readString(), Color(reader.readUint32()));
      case _changeNodeRadiusAction:
        return ae.ChangeNodeRadiusAction(reader.readString(), reader.readDouble());
      case _changeNodeTextPropertiesAction:
        return ae.ChangeNodeTextPropertiesAction(reader.readString(),
          text: reader.readString(),
          textCentered: reader.readBool(),
          style: TextStyle(
            color: Color(reader.readUint32()),
            fontSize: reader.readDouble(),
            fontWeight: FontWeight.values[(reader.readInt() ~/ 100 - 1).clamp(0, 8)]
          ),
        );
      case _changeNodeSelectionAction:
        return ae.SelectNodeAction(reader.readString(), reader.readBool());
      
      case _changeEdgeDirectionAction:
        return ae.ChangeEdgeDirectoinAction(reader.readString(), reader.readString(), EdgeDirection.values[reader.readInt()]);
      
      case _changeEdgeTextPropertiesAction:
        return ae.ChangeEdgeTextPropertiesAction(reader.readString(), reader.readString(), reader.readString(), TextStyle(
          color: Color(reader.readUint32()),
          fontSize: reader.readDouble(),
          fontWeight: FontWeight.values[(reader.readInt() ~/ 100 - 1).clamp(0, 8)]
        ));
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
        writer.writeString(action.nodeId);
        writer.writeDouble(obj.offset.dx);
        writer.writeDouble(obj.offset.dy);
      break;
      case ae.ChangeNodeColorAction action:
        writer.writeByte(_changeNodeColorAction);
        writer.writeString(action.nodeId);
        writer.writeUint32(action.color.toARGB32());
      break;
      case ae.ChangeNodeRadiusAction action:
        writer.writeByte(_changeNodeRadiusAction);
        writer.writeString(action.nodeId);
        writer.writeDouble(action.radius);
      break;
      case ae.ChangeNodeTextPropertiesAction action:
        writer.writeByte(_changeNodeTextPropertiesAction);
        writer.writeString(action.nodeId);
        writer.writeString(action.text??'');
        writer.writeBool(action.textCentered??false);
        writer.writeUint32(action.style?.color?.toARGB32()??ColorsManager.black.toARGB32());
        writer.writeDouble(action.style?.fontSize??18);
        writer.writeInt(action.style?.fontWeight?.value??FontWeight.normal.value);
      break;
      case ae.SelectNodeAction action:
        writer.writeByte(_changeNodeSelectionAction);
        writer.writeString(action.nodeId);
        writer.writeBool(action.isSelected);
      break;

      case ae.ChangeEdgeDirectoinAction action:
        writer.writeByte(_changeEdgeDirectionAction);
        writer.writeString(action.aId);
        writer.writeString(action.bId);
        writer.writeInt(action.direction.index);

      case ae.ChangeEdgeTextPropertiesAction action:
        writer.writeByte(_changeEdgeTextPropertiesAction);
        writer.writeString(action.aId);
        writer.writeString(action.bId);
        writer.writeString(action.text);
        writer.writeUint32(action.style.color?.toARGB32()??ColorsManager.black.toARGB32());
        writer.writeDouble(action.style.fontSize??18);
        writer.writeInt(action.style.fontWeight?.value??FontWeight.normal.value);
      break;
      default:
        throw('UnImplemented Type, Check if this type was registered in the actions type adapter first');
    }
  }
  
}