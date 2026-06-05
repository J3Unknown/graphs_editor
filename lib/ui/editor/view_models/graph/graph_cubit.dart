import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graphs_editor/data/models/graph/edge.dart';
import 'package:graphs_editor/data/models/graph/node.dart';
import 'package:graphs_editor/data/repositories/project_repo.dart';
import 'package:graphs_editor/ui/editor/view_models/graph/graph_states.dart';

class GraphCubit extends Cubit<GraphStates>{
  GraphCubit():super(GraphInitState());

  static GraphCubit get(context) => BlocProvider.of(context);

  void addNode(Node node) async{
    emit(GraphCommitToNodeLoadingState());
    if(await ProjectRepo.addNode(node)){
      emit(GraphCommitToNodeSucccessState());
    } else {
      emit(GraphCommitToNodeErrorState());
    }
  }

  void addEdge(Edge edge) async{
    emit(GraphCommitToNodeLoadingState());
    if(await ProjectRepo.addEdge(edge)){
      emit(GraphCommitToNodeSucccessState());
    } else {
      emit(GraphCommitToNodeErrorState());
    }
  }
}
