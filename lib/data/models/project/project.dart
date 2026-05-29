import 'package:flutter/painting.dart';
import 'package:graphs_editor/data/models/graph/graph.dart';
import 'package:graphs_editor/data/models/steps/steps.dart';
import 'package:graphs_editor/utils/colors_manager.dart';
import 'package:uuid/uuid.dart';

class Project{
  static final _uuid = Uuid();
  late final String projectId;
  late String projectName;
  Graph? graph;
  Duration stepsDelay;
  Color? iconColor;
  Steps? steps;
  

  Project({String? id, required this.projectName, this.graph, this.stepsDelay = const Duration(milliseconds: 500), this.iconColor, this.steps}){
    if(id != null){
      projectId = id;
    } else {
      projectId = _uuid.v4();
    }
    iconColor = iconColor??ColorsManager.blue;
  }
}