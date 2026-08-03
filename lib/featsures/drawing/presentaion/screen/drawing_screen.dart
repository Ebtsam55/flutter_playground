

import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '/featsures/drawing/presentaion/bloc/drawing_event.dart';
import '/featsures/drawing/presentaion/bloc/drawing_state.dart';
import '/featsures/drawing/presentaion/bloc/drawing_bloc.dart';
import '/featsures/drawing/presentaion/widgets/color_button.dart';
import '/featsures/drawing/presentaion/painter/drawing_painter.dart';
import 'dart:ui' as ui;

import 'package:vision_gallery_saver/vision_gallery_saver.dart';
class DrawingScreen extends StatelessWidget {
   DrawingScreen({super.key});
  final GlobalKey repaintKey = GlobalKey();
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ColorButton(color: Colors.black),
          ColorButton(color: Colors.red),
          ColorButton(color: Colors.blue),
          ColorButton(color: Colors.green),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () {
              context.read<DrawingBloc>().add(
                ClearDrawing(),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: () async {
              final bytes = await captureImage();

              await VisionGallerySaver.saveImage(
                bytes,
                name: "painting_${DateTime.now().millisecondsSinceEpoch}",
              );

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Image saved!"),
                ),
              );
            },
          )
        ],
      ),
      body: BlocBuilder<DrawingBloc, DrawingState>(
        builder: (context, state) {
          return GestureDetector(
            onPanStart: (details) {
              context.read<DrawingBloc>().add(
                StartDrawing(details.localPosition),
              );
            },
            onPanUpdate: (details) {
              context.read<DrawingBloc>().add(
                Drawing(details.localPosition),
              );
            },
            onPanEnd: (_) {
              context.read<DrawingBloc>().add(
                StopDrawing(),
              );
            },
            child: RepaintBoundary(
              key: repaintKey,
              child: CustomPaint(
                size: Size.infinite,
                painter: DrawingPainter(state.strokes),
              ),
            ),
          );
        },
      ),
    );

  }

  Future<Uint8List> captureImage() async {
    final boundary =
    repaintKey.currentContext!.findRenderObject()
    as RenderRepaintBoundary;

    final ui.Image image =
    await boundary.toImage(
      pixelRatio: 3,
    );

    final byteData =
    await image.toByteData(
      format: ui.ImageByteFormat.png,
    );

    return byteData!.buffer.asUint8List();
  }

}