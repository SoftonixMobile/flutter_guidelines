import 'package:analyzer/analysis_rule/analysis_rule.dart';
import 'package:analyzer/analysis_rule/rule_visitor_registry.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/token.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/dart/element/element.dart';

/// Libraries that declare the Flutter SDK's own colours, styles, icons and
/// widgets. Material and Cupertino also ship as `material_ui` /
/// `cupertino_ui`, which declare their own copies.
const flutterLibraries = [
  'dart:ui',
  'package:flutter/',
  'package:material_ui/',
  'package:cupertino_ui/',
  'package:cupertino_icons/',
];

/// Whether [element] is declared in a library whose URI starts with one of
/// [libraries].
bool isDeclaredIn(Element element, List<String> libraries) {
  final uri = element.library?.uri.toString();
  return uri != null && libraries.any(uri.startsWith);
}

/// Whether [element] is a class named one of [names], declared in one of
/// [libraries].
bool isClass(
  Element? element,
  Set<String> names, {
  List<String> libraries = flutterLibraries,
}) =>
    element is InterfaceElement &&
    names.contains(element.name) &&
    isDeclaredIn(element, libraries);

/// Whether [expression] is a number literal other than zero, such as `8`,
/// `-4` or `(1.5)`.
bool isNonZeroNumber(Expression expression) {
  var value = expression.unParenthesized;
  if (value is PrefixExpression && value.operator.type == TokenType.MINUS) {
    value = value.operand.unParenthesized;
  }
  return switch (value) {
    IntegerLiteral(:final value) => value != null && value != 0,
    DoubleLiteral(:final value) => value != 0,
    _ => false,
  };
}

/// Called for each constructor call: `Foo.bar(...)` or a dot shorthand such
/// as `const .all(8)`. [node] is the whole call.
typedef ConstructorCallback = void Function(
  ConstructorElement constructor,
  ArgumentList arguments,
  Expression node,
);

/// Called for each use of a static member, such as `Colors.red`. [node] is
/// the whole reference, including the class name.
typedef StaticMemberCallback = void Function(
  Element member,
  InterfaceElement owner,
  Expression node,
);

/// Visits every constructor call with [onCall].
void addConstructorCalls(
  RuleVisitorRegistry registry,
  AnalysisRule rule,
  ConstructorCallback onCall,
) {
  final visitor = _ConstructorCallVisitor(onCall);
  registry
    ..addInstanceCreationExpression(rule, visitor)
    ..addDotShorthandConstructorInvocation(rule, visitor);
}

/// Visits every use of a static field, getter or method with [onUse].
void addStaticMemberUses(
  RuleVisitorRegistry registry,
  AnalysisRule rule,
  StaticMemberCallback onUse,
) {
  registry.addSimpleIdentifier(rule, _StaticMemberVisitor(onUse));
}

class _ConstructorCallVisitor(final ConstructorCallback _onCall)
    extends SimpleAstVisitor<void> {
  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    final constructor = node.constructorName.element;
    if (constructor != null) _onCall(constructor, node.argumentList, node);
  }

  @override
  void visitDotShorthandConstructorInvocation(
    DotShorthandConstructorInvocation node,
  ) {
    final constructor = node.constructorName.element;
    if (constructor is ConstructorElement) {
      _onCall(constructor, node.argumentList, node);
    }
  }
}

class _StaticMemberVisitor(final StaticMemberCallback _onUse)
    extends SimpleAstVisitor<void> {
  @override
  void visitSimpleIdentifier(SimpleIdentifier node) {
    if (node.inDeclarationContext()) return;
    if (node.thisOrAncestorOfType<Comment>() != null) return;

    final member = node.element;
    final isStatic = switch (member) {
      ExecutableElement(:final isStatic) => isStatic,
      FieldElement(:final isStatic) => isStatic,
      _ => false,
    };
    if (!isStatic) return;
    final owner = member!.enclosingElement;
    if (owner is! InterfaceElement) return;

    final parent = node.parent;
    final whole = switch (parent) {
      PrefixedIdentifier(:final identifier) when identifier == node => parent,
      PropertyAccess(:final propertyName) when propertyName == node => parent,
      _ => node,
    };
    _onUse(member, owner, whole);
  }
}
