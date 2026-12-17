import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/error/error.dart';

import '../elements.dart';
import '../file_scope.dart';

/// Bans colours that don't come from `AppColorsTheme`: `Color(...)` and its
/// other constructors, `Colors.*`, `CupertinoColors.*` and the raw `AppColors`
/// palette.
class AvoidRawColors() extends AnalysisRule {
  this : super(name: _name, description: _description);

  static const _name = 'avoid_raw_colors';

  static const _description =
      'Read colours from AppColorsTheme, not from Color(...), Colors or the '
      'raw AppColors palette.';

  static const code = LintCode(
    _name,
    "'{0}' is a raw colour.",
    correctionMessage:
        'Use a colour from AppColorsTheme (context.theme.colorsTheme). If none '
        'fits, add a token to ui_kit.',
  );

  static const _colorClasses = {
    'Color',
    'ColorSwatch',
    'MaterialColor',
    'MaterialAccentColor',
    'CupertinoDynamicColor',
  };
  static const _paletteClasses = {'Colors', 'CupertinoColors'};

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
      if (isClass(constructor.enclosingElement, _colorClasses)) {
        reportAtNode(node, arguments: [_label(constructor)]);
      }
    });
    addStaticMemberUses(registry, this, (_, owner, node) {
      if (isClass(owner, _paletteClasses) || owner.name == 'AppColors') {
        reportAtNode(node, arguments: [node.toSource()]);
      }
    });
  }

  static String _label(ConstructorElement constructor) {
    final className = constructor.enclosingElement.name;
    final name = constructor.name;
    return name == null || name == 'new'
        ? '$className(...)'
        : '$className.$name(...)';
  }
}
