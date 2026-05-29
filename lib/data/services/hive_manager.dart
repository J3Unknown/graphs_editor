import 'package:graphs_editor/data/models/actions/adapters/actions_type_adapter.dart';
import 'package:graphs_editor/data/models/graph/adatpers/edge_type_adapter.dart';
import 'package:graphs_editor/data/models/graph/adatpers/graph_type_adapter.dart';
import 'package:graphs_editor/data/models/graph/adatpers/node_type_adapter.dart';
import 'package:graphs_editor/data/models/project/adapters/project_type_adapter.dart';
import 'package:graphs_editor/data/models/project/project.dart';
import 'package:graphs_editor/data/models/steps/adapters/steps_type_adapter.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';

class HiveManager{
  late Box<Project> _projectBox;
  HiveManager._();
  static final HiveManager instance = HiveManager._();
  
  Future<void> init() async{
    Hive.registerAdapter(NodeTypeAdapter());
    Hive.registerAdapter(EdgeTypeAdapter());
    Hive.registerAdapter(GraphTypeAdapter());
    Hive.registerAdapter(ActionsTypeAdapter());
    Hive.registerAdapter(StepsTypeAdapter());
    Hive.registerAdapter(ProjectTypeAdapter());
    final dir = await getApplicationDocumentsDirectory();
    _projectBox = await Hive.openBox('projects', path: dir.path);
  }

  Future<List<Project>?> getProjects() async{
    return _projectBox.values.toList();
  }

  Future<bool> addUpdateProject(Project project) async{
    try{
      _projectBox.put(project.projectId, project);
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> deleteProject(Project project) async{
    try{
      _projectBox.delete(project.projectId);
      return true;
    } catch (e){
      return true;
    }
  }
}