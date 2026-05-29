import 'package:graphs_editor/data/models/graph/edge.dart';
import 'package:graphs_editor/data/models/graph/graph.dart';
import 'package:graphs_editor/data/models/graph/node.dart';
import 'package:hive/hive.dart';

class GraphTypeAdapter extends TypeAdapter<Graph>{
  @override
  int get typeId => 1;

  @override
  Graph read(BinaryReader reader) {
    return Graph(
      reader.readList().cast<Node>(),
      reader.readList().cast<Edge>()
    );
  }

  @override
  void write(BinaryWriter writer, Graph obj) {
    writer.writeList(obj.nodes);
    writer.writeList(obj.edges);
  }
}