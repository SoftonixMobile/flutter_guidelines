// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_gradients_theme.dart';

// **************************************************************************
// TailorAnnotationsGenerator
// **************************************************************************

mixin _$AppGradientsThemeTailorMixin on ThemeExtension<AppGradientsTheme> {
  LinearGradient get glassShade;
  SweepGradient get glassHighlightStroke;

  @override
  AppGradientsTheme copyWith({
    LinearGradient? glassShade,
    SweepGradient? glassHighlightStroke,
  }) {
    return AppGradientsTheme(
      glassShade: glassShade ?? this.glassShade,
      glassHighlightStroke: glassHighlightStroke ?? this.glassHighlightStroke,
    );
  }

  @override
  AppGradientsTheme lerp(
    covariant ThemeExtension<AppGradientsTheme>? other,
    double t,
  ) {
    if (other is! AppGradientsTheme) return this as AppGradientsTheme;
    return AppGradientsTheme(
      glassShade: const LinearGradientEncoder().lerp(
        glassShade,
        other.glassShade,
        t,
      ),
      glassHighlightStroke: const SweepGradientEncoder().lerp(
        glassHighlightStroke,
        other.glassHighlightStroke,
        t,
      ),
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AppGradientsTheme &&
            const DeepCollectionEquality().equals(
              glassShade,
              other.glassShade,
            ) &&
            const DeepCollectionEquality().equals(
              glassHighlightStroke,
              other.glassHighlightStroke,
            ));
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType.hashCode,
      const DeepCollectionEquality().hash(glassShade),
      const DeepCollectionEquality().hash(glassHighlightStroke),
    );
  }
}
