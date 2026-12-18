import 'package:flutter/animation.dart';

abstract final class AppCurves() {
  static const Curve standard = Curves.easeOut;
  static const Curve emphasized = Curves.easeInOut;
  static const Curve decelerate = Curves.decelerate;
  static const Curve enter = Curves.easeOutCubic;
  static const Curve exit = Curves.easeInCubic;
}
