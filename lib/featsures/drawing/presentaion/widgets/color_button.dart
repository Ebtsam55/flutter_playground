import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '/featsures/drawing/presentaion/bloc/drawing_bloc.dart';


import '../bloc/drawing_event.dart';

 class ColorButton extends StatelessWidget {
  final Color color;

  const ColorButton({super.key, required this.color});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.read<DrawingBloc>().add(
          ChangeColor(color),
        );
    },
    child: Container(
      width: 40,
      height: 40,
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    ),
  );
}}