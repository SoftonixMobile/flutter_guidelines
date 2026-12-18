import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/error/error.dart';

import '../elements.dart';
import '../file_scope.dart';

/// Bans `TextStyle(...)`: text styles come from `AppTypographyTheme`.
/// Deriving one from a token (`copyWith`) is allowed.
class AvoidRawTextStyles() extends AnalysisRule {
  this : super(name: _name, description: _description);

  static const _name = 'avoid_raw_text_styles';

  static const _description =
      'Read text styles from AppTypographyTheme, not from TextStyle(...).';

  static const code = LintCode(
    _name,
    'TextStyle(...) is a raw text style.',
    correctionMessage:
        'Use a style from AppTypographyTheme (context.theme.typographyTheme), '
        'with copyWith if needed. If none fits, add a token to ui_kit.',
  );

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    final scope = FileScope.of(context.libraryElement?.uri);
    if (scope == null || !scope.checksTokens) return;

    addConstructorCalls(registry, this, (constructor, _, node) {
      if (isClass(constructor.enclosingElement, const {'TextStyle'})) {
        reportAtNode(node);
      }
    });
  }
}
