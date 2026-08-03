import 'dart:ui';

class Stroke {
  final List<Offset> points;
  final Color color;


  Stroke({
    required this.points,
    required this.color,
  });

  Stroke copyWith({
    List<Offset>? points,
    Color? color,

  }) {
    return Stroke(
      points: points ?? this.points,  color: color??this.color

    );
  }
}