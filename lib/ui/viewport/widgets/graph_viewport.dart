import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:vector_math/vector_math_64.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graphs_editor/data/models/graph/node.dart';
import 'package:graphs_editor/data/repositories/project_repo.dart';
import 'package:graphs_editor/ui/core/widgets/graph_painter.dart';
import 'package:graphs_editor/ui/viewport/view_models/viewer_bloc.dart';

class GraphViewport extends StatefulWidget {
  const GraphViewport({super.key});

  @override
  State<GraphViewport> createState() => _GraphViewportState();
}

class _GraphViewportState extends State<GraphViewport> {
  final TransformationController transformationController = TransformationController();

  Offset? dragOffset;
  late ViewerBloc bloc;
  bool _initialized = false;
  @override
  void initState() {
    super.initState();
    if(!_initialized){
      WidgetsBinding.instance.addPostFrameCallback((_) {
        fitView();
        _initialized = true;  
      });
    }
    bloc = ViewerBloc.get(context);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder(
      bloc: bloc,
      builder: (context, state) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapUp: (TapUpDetails details){
          final worldPosition = toWorld(details.globalPosition);
          bloc.handleSelection(worldPosition);
          if(bloc.selectedNode != null){
            dragOffset = bloc.selectedNode!.offset - worldPosition;
          }
        },
        onLongPressMoveUpdate: (LongPressMoveUpdateDetails details){
          if(bloc.selectedNode == null) return;
          final worldPosition = toWorld(details.globalPosition);
          bloc.selectedNode!.offset = worldPosition + dragOffset!;
          setState(() {});
        },
        child: InteractiveViewer(
          boundaryMargin: EdgeInsets.all(1000),
          transformationController: transformationController,
          constrained: false,
          maxScale: 5,
          minScale: 0.2,
          child: CustomPaint(
            size: Size(10000, 10000),
            painter: GraphPainter(ProjectRepo.project.graph),
          ),
        ),
      ),
    );
  }

  Offset toWorld(Offset globalPosition) {
    final renderBox = context.findRenderObject() as RenderBox?;
    if(renderBox == null) return globalPosition;

    final localPosition = renderBox.globalToLocal(globalPosition);

    final inverseMatrix = Matrix4.inverted(
      transformationController.value,
    );

    return MatrixUtils.transformPoint(
      inverseMatrix,
      localPosition,
    );
  }

  void fitView(){
    log('calculating......');
    final size = MediaQuery.of(context).size;

    if(ProjectRepo.project.graph == null) return;
    Node firstNode = ProjectRepo.project.graph!.nodes.first;
    double minWidth = firstNode.offset.dx;
    double maxWidth = firstNode.offset.dx;
    double minHeight = firstNode.offset.dy;
    double maxHeight = firstNode.offset.dy;

    for(Node node in ProjectRepo.project.graph!.nodes){
      if(node.offset.dx < minWidth) minWidth = node.offset.dx;
      if(node.offset.dx > maxWidth) maxWidth = node.offset.dx;
      if(node.offset.dy < minHeight) minHeight = node.offset.dy;
      if(node.offset.dy > maxHeight) maxHeight = node.offset.dy;
    }

    final boundsWidth = maxWidth - minWidth;
    final boundsHeight = maxHeight  - minHeight;
    const padding = 40.0;

    final scaleX = (size.width - padding * 2) / boundsWidth;
    final scaleY = (size.height - padding * 2) / boundsHeight;
    final scale = scaleX < scaleY ? scaleX : scaleY;

    final clampedScale = scale.clamp(0.1, 1.0);

    double centerWidth = boundsWidth /2 + minWidth ;
    double centerHeight = boundsHeight /2 + minHeight ;

    final tx = -centerWidth * clampedScale + size.width / 2;
    final ty = -centerHeight * clampedScale + size.height / 2;
      
    transformationController.value = Matrix4.identity()..translateByVector3(Vector3(tx, ty, 0))..scaleByVector3(Vector3(clampedScale, clampedScale, 1));
  }
  
}