import 'package:flutter/animation.dart';
import 'package:graphs_editor/data/models/graph/graph.dart';
import 'package:graphs_editor/data/models/project/project.dart';
import 'package:graphs_editor/data/models/steps/steps.dart';
import 'package:graphs_editor/utils/colors_manager.dart';
import 'package:hive/hive.dart';

class ProjectTypeAdapter extends TypeAdapter<Project>{
  @override
  int get typeId => 0;

  @override
  Project read(BinaryReader reader) {
    return Project(
      id: reader.readString(),
      projectName: reader.readString(),
      iconColor: Color(reader.readUint32()),
      stepsDelay: Duration(microseconds: reader.readInt()),
      graph: reader.read() as Graph?,
      steps: reader.read() as Steps?,
    );
  }

  @override
  void write(BinaryWriter writer, Project obj) {
    writer.writeString(obj.projectId);
    writer.writeString(obj.projectName);
    writer.writeUint32(obj.iconColor?.toARGB32()??ColorsManager.blue.toARGB32());
    writer.writeInt(obj.stepsDelay.inMicroseconds);
    writer.write(obj.graph);
    writer.write(obj.steps);
  }
}