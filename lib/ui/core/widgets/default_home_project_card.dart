import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:graphs_editor/data/models/project/project.dart';
import 'package:graphs_editor/ui/core/widgets/default_button.dart';
import 'package:graphs_editor/ui/home/view_models/home_cubit.dart';
import 'package:graphs_editor/utils/assets_manager.dart';
import 'package:graphs_editor/utils/colors_manager.dart';
import 'package:graphs_editor/utils/routes_manager.dart';

class DefaultHomeProjectCard extends StatelessWidget {
  const DefaultHomeProjectCard({
    super.key,
    required this.project
  });
  final Project project;
  @override
  Widget build(BuildContext context) {
    final boxColor = project.iconColor ?? ColorsManager.blue;
    final hsl = HSLColor.fromColor(boxColor);
    final iconColor = hsl.withLightness((hsl.lightness - 0.3).clamp(0.0, 1.0)).toColor();

    return SizedBox(
      height: 100,
      child: InkWell(
        onTap: () => GoRouter.of(context).push(RoutesManager.editor, extra: project),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: Row(
              spacing: 16,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: boxColor
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Image.asset(
                      AssetsManager.graphIconPng, 
                      fit: BoxFit.contain, 
                      height: 30, 
                      width: 30,
                      color: iconColor,
                    ),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    mainAxisAlignment: .center,
                    children: [
                      Row(
                        children: [
                          Expanded(child: Text(project.projectName, style: Theme.of(context).textTheme.titleLarge, maxLines: 1, overflow: TextOverflow.ellipsis,)),
                          IconButton(
                            onPressed: () async{
                              final result = await showDialog(
                                context: context, 
                                builder: (context) => AlertDialog(
                                  title: Text('Delete Project', textAlign: .center,),
                                  content: Text('ARE YOU SURE!!\nYou want to delete the project permenently?', textAlign: .center,),
                                  actions: [
                                    DefaultButton(
                                      title: 'Confirm', 
                                      backgroundColor: ColorsManager.red,
                                      onPressed: () => Navigator.pop(context, true)
                                    )
                                  ],
                                )
                              );
                              if(!context.mounted)return;
                              if(result == null || result is bool && !result)return;
                              
                              HomeCubit.get(context).deleteProject(project);
                            }, icon: Icon(Icons.delete, color: ColorsManager.red,)
                          )
                        ],
                      ),
                      Text('${project.graph?.nodes.length??0} nodes • ${project.graph?.edges.length??0} edges • ${project.steps?.actions.length??0} steps', style: Theme.of(context).textTheme.labelLarge!.copyWith(color: ColorsManager.secondaryText), maxLines: 1, overflow: TextOverflow.ellipsis,)
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
