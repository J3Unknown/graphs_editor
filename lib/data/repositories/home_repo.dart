import 'dart:developer';

import 'package:graphs_editor/data/models/project/project.dart';
import 'package:graphs_editor/data/services/hive.dart';

class HomeRepo {
  static List<Project> projects = [];

  Future<bool> init() async{
    try{
      projects = await HiveManager.instance.getProjects()??[];
      return true;
    } catch (e){
      log(e.toString());
      return false;
    }
  }
}