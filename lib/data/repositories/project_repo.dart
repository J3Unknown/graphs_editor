import 'dart:developer';

import 'package:graphs_editor/data/models/graph/edge.dart';
import 'package:graphs_editor/data/models/graph/graph.dart';
import 'package:graphs_editor/data/models/graph/node.dart';
import 'package:graphs_editor/data/models/project/project.dart';

class ProjectRepo {
  static late Project project;

  static Future<bool> addNode(Node node) async{

    try{
      project.graph ??= Graph([], []);
      project.graph!.nodes.add(node);
      return true;
    } catch (e) {
      log(e.toString());
      return false;
    }
  } 
  
  static Future<bool> addEdge(Edge edge) async{

    try{
      project.graph ??= Graph([], []);
      project.graph!.edges.add(edge);
      return true;
    } catch (e) {
      log(e.toString());
      return false;
    }
  } 
}