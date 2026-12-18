import 'package:analysis_server_plugin/plugin.dart';
import 'package:analysis_server_plugin/registry.dart';

import 'src/rules/avoid_material_icons.dart';
import 'src/rules/avoid_raw_colors.dart';
import 'src/rules/avoid_raw_dimensions.dart';
import 'src/rules/avoid_raw_motion.dart';
import 'src/rules/avoid_raw_text_styles.dart';
import 'src/rules/prefer_ui_kit_widgets.dart';

/// The entry point the analysis server loads.
final plugin = AppLintsPlugin();

class AppLintsPlugin() extends Plugin {
  @override
  String get name => 'app_lints';

  @override
  void register(PluginRegistry registry) {
    registry
      ..registerLintRule(AvoidRawColors())
      ..registerLintRule(AvoidRawTextStyles())
      ..registerLintRule(AvoidMaterialIcons())
      ..registerLintRule(AvoidRawDimensions())
      ..registerLintRule(AvoidRawMotion())
      ..registerLintRule(PreferUiKitWidgets());
  }
}
