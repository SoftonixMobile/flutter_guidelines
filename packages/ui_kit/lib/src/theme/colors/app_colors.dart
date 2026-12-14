import 'package:flutter/painting.dart';

abstract final class AppColors() {
  // Base
  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF000000);
  static const Color transparent = Color(0x00000000);

  // Brand — primary scale
  static const primary50 = Color(0xFFE7F3FF);
  static const primary100 = Color(0xFFCFE7FE);
  static const primary200 = Color(0xFFA0CFFE);
  static const primary300 = Color(0xFF70B6FD);
  static const primary400 = Color(0xFF419EFD);
  static const primary500 = Color(0xFF1186FC);
  static const primary600 = Color(0xFF0E6BCA);
  static const primary700 = Color(0xFF0A5097);
  static const primary800 = Color(0xFF073665);
  static const primary900 = Color(0xFF031B32);

  // Neutral — grey scale (cool, slightly blue)
  static const grey50 = Color(0xFFF8FAFC);
  static const grey100 = Color(0xFFF1F5F9);
  static const grey200 = Color(0xFFE2E8F0);
  static const grey300 = Color(0xFFCBD5E1);
  static const grey400 = Color(0xFF94A3B8);
  static const grey500 = Color(0xFF64748B);
  static const grey600 = Color(0xFF475569);
  static const grey700 = Color(0xFF334155);
  static const grey800 = Color(0xFF1E293B);
  static const grey900 = Color(0xFF0F172A);

  // Semantic
  static const success = Color(0xFF16A34A);
  static const danger = Color(0xFFDC2626);

  // Translucent black, for shadows and scrims
  static const black10 = Color(0x1A000000);
  static const black40 = Color(0x66000000);
}
