import 'package:flutter_bloc/flutter_bloc.dart';
import '/featsures/drawing/models/stroke.dart';
import '/featsures/drawing/presentaion/bloc/drawing_event.dart';
import '/featsures/drawing/presentaion/bloc/drawing_state.dart';
import 'package:rxdart/rxdart.dart';

class DrawingBloc extends Bloc<DrawingEvent, DrawingState> {
  DrawingBloc() : super(const DrawingState()) {

    on<StartDrawing>((event, emit) {

      final stroke = Stroke(
        points: [event.point],
        color: state.color,
      );

      emit(
        state.copyWith(
          strokes: [
            ...state.strokes,
            stroke,
          ],
          isDrawing: true,
        ),
      );
    });

    on<Drawing>((event, emit) {

      if (!state.isDrawing) return;

      final strokes = List<Stroke>.from(state.strokes);

      final current = strokes.removeLast();

      strokes.add(
        current.copyWith(
          points: [
            ...current.points,
            event.point,
          ],
        ),
      );

      emit(
        state.copyWith(
          strokes: strokes,
        ),
      );
    }, transformer: (events, mapper)=> events.throttleTime(const Duration(milliseconds: 16)).asyncExpand(mapper));

    on<StopDrawing>((event, emit) {

      emit(
        state.copyWith(
          isDrawing: false,
        ),
      );

    });
    on<ClearDrawing>((event, emit) {
      emit(
        state.copyWith(
          strokes: [],
        ),
      );
    });

    on<ChangeColor>((event, emit) {
      emit(
        state.copyWith(
          color: event.color,
        ),
      );
    });

  }
}