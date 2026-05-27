import 'package:graphs_editor/data/models/graph/edge.dart';
import 'package:graphs_editor/data/models/graph/node.dart';

class Graph{
  List<Node> nodes = [];
  List<Edge> edges = [];

  Graph(this.nodes, this.edges);
}