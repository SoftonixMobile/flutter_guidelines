import 'package:material_ui/material_ui.dart';

abstract final class AppTypography() {
  static TextStyle displayLg({String? fontFamily}) => TextStyle(
    fontFamily: fontFamily,
    fontSize: 32,
    fontWeight: .w700,
    letterSpacing: 0,
    height: 1.25,
  );

  static TextStyle displaySm({String? fontFamily}) => TextStyle(
    fontFamily: fontFamily,
    fontSize: 24,
    fontWeight: .w600,
    letterSpacing: 0,
    height: 1.33,
  );

  static TextStyle titleLg({String? fontFamily}) => TextStyle(
    fontFamily: fontFamily,
    fontSize: 20,
    fontWeight: .w600,
    letterSpacing: 0,
    height: 1.4,
  );

  static TextStyle titleSm({String? fontFamily}) => TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: .w600,
    letterSpacing: 0,
    height: 1.5,
  );

  static TextStyle bodyLg({String? fontFamily}) => TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: .w400,
    letterSpacing: 0,
    height: 1.5,
  );

  static TextStyle bodySm({String? fontFamily}) => TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: .w400,
    letterSpacing: 0,
    height: 1.43,
  );

  static TextStyle captionLg({String? fontFamily}) => TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: .w500,
    letterSpacing: 0,
    height: 1.33,
  );

  static TextStyle captionSm({String? fontFamily}) => TextStyle(
    fontFamily: fontFamily,
    fontSize: 10,
    fontWeight: .w400,
    letterSpacing: 0,
    height: 1.4,
  );
}
