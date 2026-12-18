import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_context.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/error/error.dart';

import '../elements.dart';
import '../file_scope.dart';

/// Bans Material and Cupertino widgets and functions that ui_kit replaces.
/// A new ui_kit widget adds its entries here in the same change.
class PreferUiKitWidgets() extends AnalysisRule {
  this : super(name: _name, description: _description);

  static const _name = 'prefer_ui_kit_widgets';

  static const _description =
      'Use the ui_kit widget instead of the Material or Cupertino one it '
      'replaces.';

  static const code = LintCode(
    _name,
    "'{0}' has a ui_kit replacement.",
    correctionMessage: 'Use {1} instead.',
  );

  static const _button = 'AppButton.primary or AppButton.secondary';
  static const _input = 'AppTextInput or AppTextArea';
  static const _dialog = 'AppDialog (shown by showAppDialog)';
  static const _sheet = 'AppBottomSheet (shown by showAppBottomSheet)';
  static const _toast = 'context.showToast';
  static const _bottomNavigation = 'AppBottomNavigationBar';

  /// Widget classes, by name, and what replaces them.
  static const _classes = {
    'ElevatedButton': _button,
    'FilledButton': _button,
    'TextButton': _button,
    'OutlinedButton': _button,
    'CupertinoButton': _button,
    'IconButton': 'AppButton.icon',
    'InkWell': 'AppPressable',
    'InkResponse': 'AppPressable',
    'CircularProgressIndicator': 'AppCircularProgressIndicator',
    'CupertinoActivityIndicator': 'AppCircularProgressIndicator',
    'TextField': _input,
    'TextFormField': _input,
    'CupertinoTextField': _input,
    'SearchBar': 'AppSearchInput',
    'CupertinoSearchTextField': 'AppSearchInput',
    'DropdownButton': 'AppDropdown',
    'DropdownButtonFormField': 'AppDropdown',
    'DropdownMenu': 'AppDropdown',
    'Checkbox': 'AppCheckbox',
    'CheckboxListTile': 'AppCheckbox',
    'CupertinoCheckbox': 'AppCheckbox',
    'Radio': 'AppRadio',
    'RadioListTile': 'AppRadio',
    'CupertinoRadio': 'AppRadio',
    'Switch': 'AppSwitch',
    'SwitchListTile': 'AppSwitch',
    'CupertinoSwitch': 'AppSwitch',
    'AlertDialog': _dialog,
    'SimpleDialog': _dialog,
    'Dialog': _dialog,
    'CupertinoAlertDialog': _dialog,
    'BottomSheet': _sheet,
    'BottomNavigationBar': _bottomNavigation,
    'NavigationBar': _bottomNavigation,
    'CupertinoTabBar': _bottomNavigation,
    'TabBar': 'AppTabBar',
    'SegmentedButton': 'AppTabBar',
    'CupertinoSlidingSegmentedControl': 'AppTabBar',
    'CupertinoSegmentedControl': 'AppTabBar',
    'SnackBar': _toast,
    'MaterialBanner': _toast,
  };

  /// Top-level functions, by name, and what replaces them.
  static const _functions = {
    'showDialog': 'showAppDialog',
    'showAdaptiveDialog': 'showAppDialog',
    'showCupertinoDialog': 'showAppDialog',
    'showGeneralDialog': 'showAppDialog',
    'showModalBottomSheet': 'showAppBottomSheet',
    'showBottomSheet': 'showAppBottomSheet',
    'showCupertinoModalPopup': 'showAppBottomSheet',
  };

  /// Instance methods, as `Class.method`, and what replaces them.
  static const _methods = {
    'ScaffoldMessengerState.showSnackBar': _toast,
    'ScaffoldMessengerState.showMaterialBanner': _toast,
    'ScaffoldState.showBottomSheet': 'showAppBottomSheet',
  };

  @override
  LintCode get diagnosticCode => code;

  @override
  void registerNodeProcessors(
    RuleVisitorRegistry registry,
    RuleContext context,
  ) {
    final scope = FileScope.of(context.libraryElement?.uri);
    if (scope == null || !scope.checksApis) return;

    addConstructorCalls(registry, this, (constructor, _, node) {
      final owner = constructor.enclosingElement;
      final replacement = _classes[owner.name];
      if (replacement != null && isDeclaredIn(owner, flutterLibraries)) {
        reportAtNode(node, arguments: [owner.name!, replacement]);
      }
    });
    registry.addMethodInvocation(this, _InvocationVisitor(this));
  }
}

class _InvocationVisitor(final PreferUiKitWidgets _rule)
    extends SimpleAstVisitor<void> {
  @override
  void visitMethodInvocation(MethodInvocation node) {
    final element = node.methodName.element;
    if (element == null || !isDeclaredIn(element, flutterLibraries)) return;

    final (label, replacement) = switch (element) {
      TopLevelFunctionElement(:final name?) => (
        name,
        PreferUiKitWidgets._functions[name],
      ),
      MethodElement(
        :final name?,
        enclosingElement: InterfaceElement(name: final owner?),
      ) =>
        (
          '$owner.$name',
          PreferUiKitWidgets._methods['$owner.$name'],
        ),
      _ => ('', null),
    };
    if (replacement != null) {
      _rule.reportAtNode(node.methodName, arguments: [label, replacement]);
    }
  }
}
