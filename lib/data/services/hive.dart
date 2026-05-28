import 'package:graphs_editor/data/models/project/project.dart';
import 'package:hive/hive.dart';

class HiveManager{
  late Box<Project> _projectBox;
  HiveManager._();
  static final HiveManager instance = HiveManager._();
  
  Future<void> init() async{
    _projectBox = await Hive.openBox('projects');
  }

  Future<List<Project>?> getProjects() async{
    return _projectBox.values.toList();
  }

  Future<bool> saveProject(Project project) async{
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

  Future<bool> updateProject(Project project) async{
    try{
      _projectBox.put(project.projectId, project);
      return true;
    } catch (e){
      return true;
    }
  }
}