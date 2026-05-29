import 'dart:math';

import 'package:graphs_editor/data/models/project/project.dart';
import 'package:graphs_editor/data/services/hive_manager.dart';
import 'package:graphs_editor/utils/colors_manager.dart';

class HomeRepo {
  static List<Project> projects = [];

  static Future<bool> init() async{
    try{
      projects = await HiveManager.instance.getProjects()??[];
      return true;
    } catch (e){
      return false;
    }
  }

  static Future<bool> createProject(String projectName) async{
    try{
      final random = Random();
      final randomColor = ColorsManager.projectColors[random.nextInt(ColorsManager.projectColors.length)];
      final Project newProject = Project(projectName: projectName, iconColor: randomColor);
      if(await HiveManager.instance.addUpdateProject(newProject)){
        projects.add(newProject);
        return true;
      }
    } catch(e){
      return false;
    }
    return false;
  }
  
  static Future<bool> deleteProject(Project project) async{
    try{
      if(await HiveManager.instance.deleteProject(project)){
        projects.remove(project);
        return true;
      }
    } catch(e){
      return false;
    }
    return false;
  }
}