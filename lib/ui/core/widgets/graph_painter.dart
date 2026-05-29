import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:graphs_editor/data/models/graph/edge.dart';
import 'package:graphs_editor/data/models/graph/graph.dart';
import 'package:graphs_editor/data/models/graph/node.dart';
import 'package:graphs_editor/utils/colors_manager.dart';
import 'package:graphs_editor/utils/constants_manager.dart';

class GraphPainter extends CustomPainter{
  GraphPainter(this.graph );
  final Graph? graph;

  @override
  void paint(Canvas canvas, Size size) {
    Paint edgePaint;
    Paint nodePaint;
    TextPainter nodeTextPainter;
    TextPainter edgeTextPainter;
    if(graph == null) return;
    for(Edge edge in graph!.edges){
      edgePaint = Paint()..color = edge.color..strokeWidth = 2;
      if(edge.isSelected){
        Paint edgeShadowPainter = Paint()..color = edge.color..strokeWidth=4..imageFilter = ImageFilter.blur(sigmaX: 10, sigmaY: 10);
        drawEdge(canvas, edge, edgeShadowPainter);
      }
      drawEdge(canvas, edge, edgePaint);
      if(edge.text != null){
        edgeTextPainter = TextPainter(
          text: TextSpan(text: edge.text, style: edge.textStyle?? TextStyle(
            color: ColorsManager.white,
            fontSize: 18
          )),
          textDirection: TextDirection.ltr
        ); 
        edgeTextPainter.layout();
        final dx = edge.b.offset.dx - edge.a.offset.dx;
        final dy = edge.b.offset.dy - edge.a.offset.dy;
        final distance = sqrt(dx*dx + dy*dy);
        if(distance == 0) continue;
        final normal = Offset(-dy /distance, dx/distance);

        final mid = Offset(
          (edge.a.offset.dx + edge.b.offset.dx) / 2,
          (edge.a.offset.dy + edge.b.offset.dy) / 2,
        );

        final offset = Offset(
          mid.dx + normal.dx *16, mid.dy + normal.dy * 16
        );

        edgeTextPainter.paint(canvas, Offset(offset.dx - edgeTextPainter.width /2, offset.dy - edgeTextPainter. height/2));
      }
    }

    for(Node node in graph!.nodes){
      nodePaint = Paint()..color = node.nodeColor..strokeWidth = 2;
      if(node.isSelected){
        Paint shadowPainter = Paint()..color = node.nodeColor..strokeWidth = 2..imageFilter=ImageFilter.blur(sigmaX: 10, sigmaY: 10);
        canvas.drawCircle(node.offset, node.radius + 2, shadowPainter);
      }
      canvas.drawCircle(node.offset, node.radius, nodePaint);
      if(node.text != null){
        nodeTextPainter = TextPainter(
          text: TextSpan(text: node.text, style: node.textStyle?? TextStyle(
            color:node.textCentered? ColorsManager.white:ColorsManager.blue,
            fontSize: 18
          )),
          textDirection: TextDirection.ltr
        ); 
        nodeTextPainter.layout();
        final offset = Offset(
          node.offset.dx - nodeTextPainter.width / 2,
          node.textCentered? node.offset.dy - node.radius/ 2 : node.offset.dy + node.radius + 8,
        );

        nodeTextPainter.paint(canvas, offset);
      }
    }

  }

  void drawEdge(
    Canvas canvas,
    Edge e,
    Paint edgePaint,
  ) {
    final dx = e.b.offset.dx - e.a.offset.dx;
    final dy = e.b.offset.dy - e.a.offset.dy;

    final distance = sqrt(dx * dx + dy * dy);
    if (distance == 0) return;

    final unit = Offset(dx / distance, dy / distance);

    const arrowSize = 12.0;

    final start = Offset(
      e.a.offset.dx + unit.dx * e.a.radius,
      e.a.offset.dy + unit.dy * e.a.radius,
    );

    final end = Offset(
      e.b.offset.dx - unit.dx * e.b.radius,
      e.b.offset.dy - unit.dy * e.b.radius,
    );

    canvas.drawLine(start, end, edgePaint);

    if (e.direction == EdgeDirection.forward ||
        e.direction == EdgeDirection.both) {
      _drawArrowHead(
        canvas,
        end - unit * arrowSize,
        end,
        edgePaint,
      );
    }

    if (e.direction == EdgeDirection.backward ||
        e.direction == EdgeDirection.both) {
      _drawArrowHead(
        canvas,
        start + unit * arrowSize,
        start,
        edgePaint,
      );
    }
  }

  void _drawArrowHead(
    Canvas canvas,
    Offset from,
    Offset to,
    Paint paint,
  ) {
    const arrowSize = 12.0;

    final angle = atan2(to.dy - from.dy, to.dx - from.dx);

    final path = Path()
      ..moveTo(to.dx, to.dy)
      ..lineTo(
        to.dx - arrowSize * cos(angle - pi / 6),
        to.dy - arrowSize * sin(angle - pi / 6),
      )
      ..moveTo(to.dx, to.dy)
      ..lineTo(
        to.dx - arrowSize * cos(angle + pi / 6),
        to.dy - arrowSize * sin(angle + pi / 6),
      );

    canvas.drawPath(
      path,
      paint
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
