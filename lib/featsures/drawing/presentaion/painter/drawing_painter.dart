import 'dart:ui';

import 'package:flutter/material.dart';

import '/featsures/drawing/models/stroke.dart';

import '../../models/stroke.dart';

class DrawingPainter extends CustomPainter {
  final List<Stroke> strokes;

  const DrawingPainter(this.strokes);

  @override
  void paint(Canvas canvas, Size size) {
    for (final stroke in strokes) {
      if (stroke.points.isEmpty) continue;

      final paint = Paint()
        ..color = stroke.color
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke;

      final path = Path();

      path.moveTo(
        stroke.points.first.dx,
        stroke.points.first.dy,
      );

      if (stroke.points.length == 1) {
        canvas.drawPoints(
          PointMode.points,
          stroke.points,
          paint,
        );
        continue;
      }

      for (int i = 1; i < stroke.points.length; i++) {
        final previous = stroke.points[i - 1];
        final current = stroke.points[i];

        final midPoint = Offset(
          (previous.dx + current.dx) / 2,
          (previous.dy + current.dy) / 2,
        );

        path.quadraticBezierTo(
          previous.dx,
          previous.dy,
          midPoint.dx,
          midPoint.dy,
        );
      }

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant DrawingPainter oldDelegate) {
    return oldDelegate.strokes != strokes;
  }
}
