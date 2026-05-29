import 'package:flutter/material.dart';
import 'package:graphs_editor/data/models/graph/node.dart';
import 'package:graphs_editor/utils/colors_manager.dart';
import 'package:hive/hive.dart';

class NodeTypeAdapter extends TypeAdapter<Node>{
  @override
  int get typeId => 3;

  @override
  Node read(BinaryReader reader) {
    return Node(
      Offset(
        reader.readDouble(),
        reader.readDouble(),
      ),
      nodeId: reader.readString(),
      isSelected: reader.readBool(),
      nodeColor: Color(reader.readUint32()),
      radius: reader.readDouble(),
      text: reader.readString(),
      textCentered: reader.readBool(),
      textStyle: TextStyle(
        color: Color(reader.readUint32()),
        fontSize: reader.readDouble(),
        fontWeight: FontWeight.values[(reader.readInt() ~/ 100 - 1).clamp(0, 8)]
      )
    );
  }

  @override
  void write(BinaryWriter writer, Node obj) {
    writer.writeDouble(obj.offset.dx);
    writer.writeDouble(obj.offset.dy);
    writer.writeString(obj.id);
    writer.writeBool(obj.isSelected);
    writer.writeUint32(obj.nodeColor.toARGB32());
    writer.writeDouble(obj.radius);
    writer.writeString(obj.text??'');
    writer.writeBool(obj.textCentered);
    writer.writeUint32(obj.textStyle?.color?.toARGB32()??ColorsManager.blue.toARGB32());
    writer.writeDouble(obj.textStyle?.fontSize??18);
    writer.writeInt(obj.textStyle?.fontWeight?.value??FontWeight.normal.value);
  }
  
}