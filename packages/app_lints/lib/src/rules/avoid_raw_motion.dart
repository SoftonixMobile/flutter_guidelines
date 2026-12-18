import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/error/error.dart';

import '../elements.dart';
import '../file_scope.dart';

/// Bans `Duration(...)` with a number literal other than `0` and `Curves.*`.
/// In the app it checks only `presentation/`, where durations are animations.
class AvoidRawMotion() extends AnalysisRule {
  this : super(name: _name, description: _description);

  static const _name = 'avoid_raw_motion';

  static const _description =
      'Use AppDurations and AppCurves, not Duration literals or Curves.';

  static const code = LintCode(
    _name,
    "'{0}' is a raw duration or curve.",
    correctionMessage:
        'Use AppDurations or AppCurves. If none fits, add a token to ui_kit.',
  );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    final scope = FileScope.of(context.libraryElement?.uri);
    if (scope == null || !scope.checksMotion) return;

    addConstructorCalls(registry, this, (constructor, arguments, node) {
      if (!isClass(
        constructor.enclosingElement,
        const {'Duration'},
        libraries: const ['dart:core'],
      )) {
        return;
      }
      final hasLiteral = arguments.arguments.any(
        (argument) => isNonZeroNumber(
          argument.argumentExpression,
        ),
      );
      if (hasLiteral) reportAtNode(node, arguments: [node.toSource()]);
    });
    addStaticMemberUses(registry, this, (_, owner, node) {
      if (isClass(owner, const {'Curves'})) {
        reportAtNode(node, arguments: [node.toSource()]);
      }
    });
  }
}
