import 'package:flutter/cupertino.dart';
import 'package:graphs_editor/data/models/graph/edge.dart';
import 'package:graphs_editor/data/models/graph/node.dart';
import 'package:graphs_editor/utils/colors_manager.dart';
import 'package:graphs_editor/utils/constants_manager.dart';
import 'package:hive/hive.dart';

class EdgeTypeAdapter extends TypeAdapter<Edge>{
  @override
  int get typeId => 2;
  
  @override
  Edge read(BinaryReader reader) {
    return Edge(
      reader.read() as Node, 
      reader.read() as Node,
      isSelected: reader.readBool(),
      color: Color(reader.readUint32()),
      direction: EdgeDirection.values[reader.readInt()],
      text: reader.readString(),
      textStyle: TextStyle(
        color: Color(reader.readUint32()),
        fontSize: reader.readDouble(),
        fontWeight: FontWeight.values[(reader.readInt() ~/ 100 - 1).clamp(0, 8)],
      )
    );
  }


  @override
  void write(BinaryWriter writer, Edge obj) {
    writer.write(obj.a);
    writer.write(obj.b);
    writer.writeBool(obj.isSelected);
    writer.writeUint32(obj.color.toARGB32());
    writer.writeInt(obj.direction.index);
    writer.writeString(obj.text??'');
    writer.writeUint32(obj.textStyle?.color?.toARGB32()??ColorsManager.black.toARGB32());
    writer.writeDouble(obj.textStyle?.fontSize??18);
    writer.writeInt(obj.textStyle?.fontWeight?.value??FontWeight.normal.value);
  }
}