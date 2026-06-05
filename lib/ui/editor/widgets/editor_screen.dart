import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graphs_editor/data/models/graph/edge.dart';
import 'package:graphs_editor/data/models/graph/node.dart';
import 'package:graphs_editor/data/models/project/project.dart';
import 'package:graphs_editor/data/repositories/project_repo.dart';
import 'package:graphs_editor/ui/core/widgets/default_button.dart';
import 'package:graphs_editor/ui/core/widgets/default_text_field.dart';
import 'package:graphs_editor/ui/editor/view_models/editor/editor_cubit.dart';
import 'package:graphs_editor/ui/editor/view_models/graph/graph_cubit.dart';
import 'package:graphs_editor/ui/viewport/view_models/viewer_bloc.dart';
import 'package:graphs_editor/ui/viewport/widgets/graph_viewport.dart';
import 'package:graphs_editor/utils/colors_manager.dart';

class EditorScreen extends StatefulWidget {
  const EditorScreen({super.key, required this.project});
  final Project project;
  @override
  State<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends State<EditorScreen> {
  late final EditorCubit cubit;
  late final GraphCubit graphCubit;
  late final ViewerBloc viewerCubit;

  @override
  void initState() {
    super.initState();
    cubit = EditorCubit.get(context);
    graphCubit = GraphCubit.get(context);
    viewerCubit = ViewerBloc.get(context);
    ProjectRepo.project = widget.project;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Editor Screen',),
      ),
      body: Stack(
        children: [
          BlocBuilder(bloc: graphCubit, builder: (_,_) => GraphViewport()),
        ],
      ),
      floatingActionButton: DecoratedBox(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            boxShadow: [
              BoxShadow(
                blurRadius: 8,
                blurStyle: BlurStyle.normal,
                color: ColorsManager.darkThemeAccent
              )
            ]
          ),
        child: FloatingActionButton(
          child: BlocBuilder(bloc: viewerCubit, builder: (_, _) => Icon(viewerCubit.selectedNode ==null && viewerCubit.selectedEdge == null? Icons.add: Icons.edit)),
          onPressed: (){
            GlobalKey<FormState> formKey = GlobalKey();
            TextEditingController titleController = TextEditingController();
            Map<String, String> nodes = {};
            List<Node>  avaliableNodes = [];
        
            for(Node node in ProjectRepo.project.graph?.nodes??[]){
              avaliableNodes.add(node);
            } 
        
            showModalBottomSheet(
              isScrollControlled: true,
              useSafeArea: true,
              context: context, 
              builder: (context) {
                return StatefulBuilder(
                  builder: (context, setState) => Padding(
                    padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom + 32, top: 16, right: 16, left: 16),
                    child: SingleChildScrollView(
                      child: Form(
                        key: formKey,
                        child: Column(
                          spacing: 16,
                          crossAxisAlignment: .start,
                          children: [
                            DefaultTextField(
                              title: 'Node Name *',
                              controller: titleController,
                              validator: (value){
                                if(value != null && value.trim().isNotEmpty) return null;
                                return 'This Field is Reqiured';
                              },
                            ),
                            if(ProjectRepo.project.graph != null && avaliableNodes.isNotEmpty)
                            Text('Select Connection Nodes'),
                            if(ProjectRepo.project.graph != null && avaliableNodes.isNotEmpty)
                            DropdownButton(
                              borderRadius: BorderRadius.circular(16),
                              dropdownColor: ColorsManager.navy,
                              isExpanded: true,
                              items: avaliableNodes.map((e) => DropdownMenuItem(value: e.id, child: Text(e.text??''))).toList(), 
                              onChanged: (value){
                                if(value!=null){
                                  nodes[value] = avaliableNodes.firstWhere((e) => e.id == value).text??'';
                                  avaliableNodes.removeWhere((e) => e.id == value);
                                  setState(() {});
                                }
                              }
                            ),
                            if(nodes.keys.isNotEmpty)
                            Text('Connected Nodes'),
                            if(nodes.keys.isNotEmpty)
                            ...nodes.keys.map((e) => SizedBox(
                              height: 80,
                              child: ListTile(
                                title: Text(nodes[e]??'', style: Theme.of(context).textTheme.bodyLarge,),
                                trailing: IconButton(onPressed: (){
                                  avaliableNodes.add(ProjectRepo.project.graph!.nodes.firstWhere((elem) => elem.id == e));
                                  nodes.remove(e);
                                  setState(() {});
                                }, icon: Icon(Icons.delete, color: ColorsManager.red,)),
                              ),
                            )),
                            DefaultButton(
                              title: 'Submit',
                              onPressed: (){
                                if(!formKey.currentState!.validate())return;
                                Node newNode = Node(Offset(0,0), text: titleController.text);
                                log('new node id: ${newNode.id}');
                                graphCubit.addNode(newNode);
                                for(String key in nodes.keys){
                                  final node =  ProjectRepo.project.graph!.nodes.firstWhere((e) => e.id == key);
                                  log('connected node: ${node.id}');
                                  graphCubit.addEdge(Edge(newNode,node));
                                }
                                Navigator.pop(context);        
                              },
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }
            );
          }
        ),
      ),
    );
  }
}