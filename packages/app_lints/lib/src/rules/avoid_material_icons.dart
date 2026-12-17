import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/error/error.dart';

import '../elements.dart';
import '../file_scope.dart';

/// Bans icons that don't come from `AppIcons`: `Icons.*`, `CupertinoIcons.*`
/// and `FontAwesomeIcons.*`.
class AvoidMaterialIcons() extends AnalysisRule {
  this : super(name: _name, description: _description);

  static const _name = 'avoid_material_icons';

  static const _description =
      'Use AppIcons, not Icons, CupertinoIcons or FontAwesomeIcons.';

  static const code = LintCode(
    _name,
    "'{0}' isn't a design-system icon.",
    correctionMessage:
        'Use AppIcons. If the icon is missing, add it to AppIcons in ui_kit.',
  );

  static const _iconClasses = {'Icons', 'CupertinoIcons', 'FontAwesomeIcons'};
  static const _iconLibraries = [
    ...flutterLibraries,
    'package:font_awesome_flutter/',
  ];

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    final scope = FileScope.of(context.libraryElement?.uri);
    if (scope == null || !scope.checksTokens) return;

    addStaticMemberUses(registry, this, (_, owner, node) {
      if (isClass(owner, _iconClasses, libraries: _iconLibraries)) {
        reportAtNode(node, arguments: [node.toSource()]);
      }
    });
  }
}
