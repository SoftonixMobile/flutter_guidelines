import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/error/error.dart';

import '../elements.dart';
import '../file_scope.dart';

/// Bans number literals other than `0` in insets, gaps, radii and sizes: any
/// argument of `EdgeInsets*`, `BorderRadius*` and `Radius`, `width`, `height`
/// and `dimension` of `SizedBox`, `size` of `Icon`. Arithmetic on tokens
/// (`AppSpacing.stack * 2`) is allowed.
///
/// The correction depends on what the literal is. Insets and gaps (a
/// `SizedBox` without a child) come from `AppSpacing`; the size of a box with
/// content belongs to the component that draws it (a size enum such as
/// `AppButtonSize`, or a named constant in the widget), not to `AppSpacing`.
class AvoidRawDimensions() extends AnalysisRule {
  this : super(name: _name, description: _description);

  static const _name = 'avoid_raw_dimensions';

  static const _description =
      'Use AppSpacing and AppInsets for insets and gaps, AppRadius for radii, '
      'AppIconSize for icons and a size owned by the component for boxes, not '
      'number literals.';

  static const code = LintCode(
    _name,
    "'{0}' is a raw {1} in {2}.",
    correctionMessage: '{3}',
  );

  /// Classes in which every argument is a dimension of one kind.
  static const _allArguments = {
    'EdgeInsets': _Dimension.inset,
    'EdgeInsetsDirectional': _Dimension.inset,
    'EdgeInsetsGeometry': _Dimension.inset,
    'BorderRadius': _Dimension.radius,
    'BorderRadiusDirectional': _Dimension.radius,
    'BorderRadiusGeometry': _Dimension.radius,
    'Radius': _Dimension.radius,
  };

  /// Classes in which only some named arguments are dimensions.
  static const _namedArguments = {
    'SizedBox': {'width', 'height', 'dimension'},
    'Icon': {'size'},
  };

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    final scope = FileScope.of(context.libraryElement?.uri);
    if (scope == null || !scope.checksTokens) return;

    addConstructorCalls(registry, this, (constructor, arguments, _) {
      final owner = constructor.enclosingElement;
      final className = owner.name;
      if (className == null || !isDeclaredIn(owner, flutterLibraries)) return;

      final _Dimension dimension;
      final Iterable<Expression> values;
      if (_allArguments[className] case final kind?) {
        dimension = kind;
        values = arguments.arguments.map(
          (argument) => argument.argumentExpression,
        );
      } else if (_namedArguments[className] case final names?) {
        final named = arguments.arguments.whereType<NamedArgument>();
        dimension = switch (className) {
          'Icon' => .iconSize,
          _ when named.any((argument) => argument.name.lexeme == 'child') =>
            .size,
          _ => .gap,
        };
        values = named
            .where((argument) => names.contains(argument.name.lexeme))
            .map((argument) => argument.argumentExpression);
      } else {
        return;
      }

      for (final value in values.where(isNonZeroNumber)) {
        reportAtNode(
          value,
          arguments: [
            value.toSource(),
            dimension.label,
            className,
            dimension.correction,
          ],
        );
      }
    });
  }
}

/// What a dimension literal is, and where its value should come from.
enum _Dimension(final String label, final String correction) {
  inset(
    'inset',
    'Use AppInsets or AppSpacing. If none fits, add a token to ui_kit.',
  ),
  gap(
    'gap',
    "Use AppSpacing, or the parent's spacing. If none fits, add a token to "
        'ui_kit.',
  ),
  size(
    'size',
    'Name the size where its component lives: a size enum such as '
        'AppButtonSize, or a constant in the widget. AppSpacing is for insets '
        'and gaps.',
  ),
  radius(
    'radius',
    'Use AppRadius. If none fits, add a token to ui_kit.',
  ),
  iconSize(
    'icon size',
    'Use AppIconSize. If none fits, add a token to ui_kit.',
  ),
}
