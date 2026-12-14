// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_typography_theme.dart';

// **************************************************************************
// TailorAnnotationsGenerator
// **************************************************************************

mixin _$AppTypographyThemeTailorMixin on ThemeExtension<AppTypographyTheme> {
  TextStyle get displayLg;
  TextStyle get displaySm;
  TextStyle get titleLg;
  TextStyle get titleSm;
  TextStyle get bodyLg;
  TextStyle get bodySm;
  TextStyle get captionLg;
  TextStyle get captionSm;

  @override
  AppTypographyTheme copyWith({
    TextStyle? displayLg,
    TextStyle? displaySm,
    TextStyle? titleLg,
    TextStyle? titleSm,
    TextStyle? bodyLg,
    TextStyle? bodySm,
    TextStyle? captionLg,
    TextStyle? captionSm,
  }) {
    return AppTypographyTheme(
      displayLg: displayLg ?? this.displayLg,
      displaySm: displaySm ?? this.displaySm,
      titleLg: titleLg ?? this.titleLg,
      titleSm: titleSm ?? this.titleSm,
      bodyLg: bodyLg ?? this.bodyLg,
      bodySm: bodySm ?? this.bodySm,
      captionLg: captionLg ?? this.captionLg,
      captionSm: captionSm ?? this.captionSm,
    );
  }

  @override
  AppTypographyTheme lerp(
    covariant ThemeExtension<AppTypographyTheme>? other,
    double t,
  ) {
    if (other is! AppTypographyTheme) return this as AppTypographyTheme;
    return AppTypographyTheme(
      displayLg: TextStyle.lerp(displayLg, other.displayLg, t)!,
      displaySm: TextStyle.lerp(displaySm, other.displaySm, t)!,
      titleLg: TextStyle.lerp(titleLg, other.titleLg, t)!,
      titleSm: TextStyle.lerp(titleSm, other.titleSm, t)!,
      bodyLg: TextStyle.lerp(bodyLg, other.bodyLg, t)!,
      bodySm: TextStyle.lerp(bodySm, other.bodySm, t)!,
      captionLg: TextStyle.lerp(captionLg, other.captionLg, t)!,
      captionSm: TextStyle.lerp(captionSm, other.captionSm, t)!,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AppTypographyTheme &&
            const DeepCollectionEquality().equals(displayLg, other.displayLg) &&
            const DeepCollectionEquality().equals(displaySm, other.displaySm) &&
            const DeepCollectionEquality().equals(titleLg, other.titleLg) &&
            const DeepCollectionEquality().equals(titleSm, other.titleSm) &&
            const DeepCollectionEquality().equals(bodyLg, other.bodyLg) &&
            const DeepCollectionEquality().equals(bodySm, other.bodySm) &&
            const DeepCollectionEquality().equals(captionLg, other.captionLg) &&
            const DeepCollectionEquality().equals(captionSm, other.captionSm));
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType.hashCode,
      const DeepCollectionEquality().hash(displayLg),
      const DeepCollectionEquality().hash(displaySm),
      const DeepCollectionEquality().hash(titleLg),
      const DeepCollectionEquality().hash(titleSm),
      const DeepCollectionEquality().hash(bodyLg),
      const DeepCollectionEquality().hash(bodySm),
      const DeepCollectionEquality().hash(captionLg),
      const DeepCollectionEquality().hash(captionSm),
    );
  }
}
