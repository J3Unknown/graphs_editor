import 'package:graphs_editor/data/models/graph/graph.dart';
import 'package:uuid/uuid.dart';

class Project{
  static final _uuid = Uuid();

  late final String projectId;
  late String projectName;
  Graph? graph;
  Duration stepsDelay;
  

  Project({String? id, required this.projectName, this.graph, this.stepsDelay = const Duration(milliseconds: 500)}){
    if(id != null){
      projectId = id;
    } else {
      projectId = _uuid.v4();
    }
  }
}