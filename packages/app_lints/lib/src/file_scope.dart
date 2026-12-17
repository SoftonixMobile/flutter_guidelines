/// Which rules apply to a library, from its `package:` URI.
///
/// | Location                     | Token rules       | API rules |
/// | ---------------------------- | ----------------- | --------- |
/// | app `lib/`                   | yes (motion only in `presentation/`) | yes |
/// | `ui_kit` `lib/src/theme/`    | no (tokens are defined there) | no |
/// | rest of `ui_kit` `lib/`      | yes               | no (ui_kit wraps these APIs) |
/// | `ui_kit_form_bloc` `lib/`    | yes               | yes       |
/// | `ui_kit_widgetbook` `lib/`   | yes               | yes       |
/// | `test/`, `bin/` (no `package:` URI) | no         | no        |
///
/// Packages without UI (`api_client`, `storage`...) don't enable the plugin.
class FileScope._(final String package, final String path) {
  static const uiKit = 'ui_kit';
  static const formBloc = 'ui_kit_form_bloc';
  static const widgetbook = 'ui_kit_widgetbook';

  /// The scope of the library at [uri], or `null` when no rule applies to it
  /// (a file outside `lib/`, such as a test).
  static FileScope? of(Uri? uri) {
    if (uri == null || uri.scheme != 'package') return null;
    final segments = uri.pathSegments;
    if (segments.length < 2) return null;
    return FileScope._(segments.first, segments.skip(1).join('/'));
  }

  bool get _isUiKit => package == uiKit;

  /// Raw colours, text styles, icons and dimensions.
  bool get checksTokens => !(_isUiKit && path.startsWith('src/theme/'));

  /// Material and Cupertino widgets and functions that ui_kit replaces.
  bool get checksApis => !_isUiKit;

  /// Raw durations and curves. In the app only under `presentation/`: the
  /// other layers use `Duration` for timeouts and cache lifetimes.
  bool get checksMotion =>
      checksTokens &&
      (_isUiKit ||
          package == formBloc ||
          package == widgetbook ||
          path.startsWith('presentation/'));
}
