import 'package:graphs_editor/data/models/actions/actions_enums.dart';
import 'package:graphs_editor/data/models/steps/steps.dart';
import 'package:hive/hive.dart';

class StepsTypeAdapter extends TypeAdapter<Steps>{
  @override
  int get typeId => 4;
  
  @override
  Steps read(BinaryReader reader) {
    return Steps(
      actions: reader.readList().cast<Actions>()
    );
  }


  @override
  void write(BinaryWriter writer, Steps obj) {
    writer.writeList(obj.actions);
  }
  
}