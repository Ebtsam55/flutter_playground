import 'package:flutter/material.dart';
import '/featsures/drawing/models/stroke.dart';



class DrawingState {
  final List<Stroke> strokes;
  final bool isDrawing;
  final Color color;

  const DrawingState({
    this.strokes = const [],
    this.isDrawing = false,
    this.color = Colors.black,
  });

  DrawingState copyWith({
    List<Stroke>? strokes,
    bool? isDrawing,
    Color? color,
  }) {
    return DrawingState(
      strokes: strokes ?? this.strokes,
      isDrawing: isDrawing ?? this.isDrawing,
      color: color ?? this.color,
    );
  }
}