// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_shadows_theme.dart';

// **************************************************************************
// TailorAnnotationsGenerator
// **************************************************************************

mixin _$AppShadowsThemeTailorMixin on ThemeExtension<AppShadowsTheme> {
  List<BoxShadow> get sm;
  List<BoxShadow> get md;
  List<BoxShadow> get lg;
  List<BoxShadow> get glass;
  List<BoxShadow> get accent;

  @override
  AppShadowsTheme copyWith({
    List<BoxShadow>? sm,
    List<BoxShadow>? md,
    List<BoxShadow>? lg,
    List<BoxShadow>? glass,
    List<BoxShadow>? accent,
  }) {
    return AppShadowsTheme(
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      glass: glass ?? this.glass,
      accent: accent ?? this.accent,
    );
  }

  @override
  AppShadowsTheme lerp(
    covariant ThemeExtension<AppShadowsTheme>? other,
    double t,
  ) {
    if (other is! AppShadowsTheme) return this as AppShadowsTheme;
    return AppShadowsTheme(
      sm: const BoxShadowsEncoder().lerp(sm, other.sm, t),
      md: const BoxShadowsEncoder().lerp(md, other.md, t),
      lg: const BoxShadowsEncoder().lerp(lg, other.lg, t),
      glass: const BoxShadowsEncoder().lerp(glass, other.glass, t),
      accent: const BoxShadowsEncoder().lerp(accent, other.accent, t),
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AppShadowsTheme &&
            const DeepCollectionEquality().equals(sm, other.sm) &&
            const DeepCollectionEquality().equals(md, other.md) &&
            const DeepCollectionEquality().equals(lg, other.lg) &&
            const DeepCollectionEquality().equals(glass, other.glass) &&
            const DeepCollectionEquality().equals(accent, other.accent));
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType.hashCode,
      const DeepCollectionEquality().hash(sm),
      const DeepCollectionEquality().hash(md),
      const DeepCollectionEquality().hash(lg),
      const DeepCollectionEquality().hash(glass),
      const DeepCollectionEquality().hash(accent),
    );
  }
}
