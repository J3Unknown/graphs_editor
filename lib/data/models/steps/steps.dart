import 'package:flutter/material.dart';

class Steps {
  List<Actions> actions;
  Duration duration;

  Steps({this.actions = const [], this.duration = const Duration(milliseconds: 500)});
}