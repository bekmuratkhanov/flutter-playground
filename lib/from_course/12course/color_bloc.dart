import 'dart:async';
import 'package:flutter/material.dart';

class ColorBloc {
  final StreamController<Color> _colorController = StreamController<Color>();

  Stream<Color> get colorStream => _colorController.stream;

  void changeColor(Color color) {
    _colorController.add(color);
  }

  void dispose() {
    _colorController.close();
  }
}
