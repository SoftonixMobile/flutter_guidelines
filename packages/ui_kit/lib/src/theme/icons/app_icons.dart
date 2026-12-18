import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/src/theme/icons/app_custom_icons.g.dart';

abstract final class AppIcons() {
  // Material
  static const IconData add = Icons.add;
  static const IconData arrowBack = Icons.arrow_back;
  static const IconData check = Icons.check;
  static const IconData checkCircle = Icons.check_circle_outline;
  static const IconData chevronDown = Icons.keyboard_arrow_down;
  static const IconData chevronRight = Icons.chevron_right;
  static const IconData close = Icons.close;
  static const IconData dashboard = Icons.dashboard_outlined;
  static const IconData edit = Icons.edit_outlined;
  static const IconData info = Icons.info_outline;
  static const IconData language = Icons.language;
  static const IconData logout = Icons.logout;
  static const IconData menu = Icons.menu;
  static const IconData message = Icons.chat_bubble_outline;
  static const IconData remove = Icons.remove;
  static const IconData search = Icons.search;
  static const IconData settings = Icons.settings_outlined;
  static const IconData visibilityOff = Icons.visibility_off_outlined;
  static const IconData visibilityOn = Icons.visibility_outlined;
  static const IconData warningCircle = Icons.error_outline;

  // Custom (assets/icons/)
  static const IconData flag = AppCustomIcons.flag;

  /// Every icon above by name, for catalogues. A new icon goes here too.
  static const Map<String, IconData> all = {
    'add': add,
    'arrowBack': arrowBack,
    'check': check,
    'checkCircle': checkCircle,
    'chevronDown': chevronDown,
    'chevronRight': chevronRight,
    'close': close,
    'dashboard': dashboard,
    'edit': edit,
    'info': info,
    'language': language,
    'logout': logout,
    'menu': menu,
    'message': message,
    'remove': remove,
    'search': search,
    'settings': settings,
    'visibilityOff': visibilityOff,
    'visibilityOn': visibilityOn,
    'warningCircle': warningCircle,
    'flag': flag,
  };
}
