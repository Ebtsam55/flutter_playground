import 'package:flutter/material.dart';

sealed class DrawingEvent {}

class StartDrawing extends DrawingEvent {
  final Offset point;

  StartDrawing(this.point);
}

class Drawing extends DrawingEvent {
  final Offset point;

  Drawing(this.point);
}

class StopDrawing extends DrawingEvent {}
class ClearDrawing extends DrawingEvent {}
class ChangeColor extends DrawingEvent {
  final Color color;

  ChangeColor(this.color);
}