import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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

  @override
  void initState() {
    super.initState();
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
            painter: GraphPainter(bloc.graph),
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
}