import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graphs_editor/ui/editor/view_models/editor/editor_states.dart';

class EditorCubit extends Cubit<EditorStates>{
  EditorCubit():super(EditorInitState());

  static EditorCubit get(context) => BlocProvider.of(context); 
}