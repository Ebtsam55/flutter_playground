import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'featsures/drawing/presentaion/bloc/drawing_bloc.dart';
import 'featsures/drawing/presentaion/screen/drawing_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:BlocProvider(
        create: (context) => DrawingBloc(),
        child:  DrawingScreen(),
      ),
    );
  }
}


