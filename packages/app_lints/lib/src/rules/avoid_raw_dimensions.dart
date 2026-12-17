import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/error/error.dart';

import '../elements.dart';
import '../file_scope.dart';

/// Bans number literals other than `0` in spacing, radius and icon size:
/// any argument of `EdgeInsets*`, `BorderRadius*` and `Radius`, `width` and
/// `height` of `SizedBox`, `dimension` of `SizedBox.square`, `size` of `Icon`.
/// Arithmetic on tokens (`AppSpacing.md * 2`) is allowed.
class AvoidRawDimensions() extends AnalysisRule {
  this : super(name: _name, description: _description);

  static const _name = 'avoid_raw_dimensions';

  static const _description =
      'Use AppSpacing, AppInsets, AppRadius and AppIconSize, not number '
      'literals, for padding, gaps, radii and icon sizes.';

  static const code = LintCode(
    _name,
    "'{0}' is a raw dimension in {1}.",
    correctionMessage:
        'Use AppSpacing, AppInsets, AppRadius or AppIconSize. If none fits, '
        'add a token to ui_kit.',
  );

  /// Classes in which every argument is a dimension.
  static const _allArguments = {
    'EdgeInsets',
    'EdgeInsetsDirectional',
    'EdgeInsetsGeometry',
    'BorderRadius',
    'BorderRadiusDirectional',
    'BorderRadiusGeometry',
    'Radius',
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

      final Iterable<Expression> values;
      if (_allArguments.contains(className)) {
        values = arguments.arguments.map(
          (argument) => argument.argumentExpression,
        );
      } else if (_namedArguments[className] case final names?) {
        values = arguments.arguments
            .whereType<NamedArgument>()
            .where((argument) => names.contains(argument.name.lexeme))
            .map((argument) => argument.argumentExpression);
      } else {
        return;
      }

      for (final value in values.where(isNonZeroNumber)) {
        reportAtNode(value, arguments: [value.toSource(), className]);
      }
    });
  }
}
