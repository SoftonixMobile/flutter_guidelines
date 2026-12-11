import 'dart:convert';
import 'dart:io';

/// This is a script to apply new changes from the flutter_guidelines project
/// to the stx_project_template brick
///
const brickPath = 'bricks/stx_project_template';
const templatePath = '$brickPath/__brick__';

const templateSources = [
  '.claude/skills',
  '.env.example',
  '.fvmrc',
  '.gitignore',
  '.vscode/launch.json',
  '.vscode/tasks.json',
  'CLAUDE.md',
  'Makefile',
  'analysis_options.yaml',
  'assets',
  'build.yaml',
  'codemagic.yaml',
  'devtools_options.yaml',
  'docs',
  'lib',
  'packages',
  'pubspec.lock',
  'pubspec.yaml',
  'resources',
  'scripts',
  'test',
];

const envExamplePath = '.env.example';
const envNameKey = 'ENV';
const envNames = ['dev', 'prod'];
const envTemplateValues = {
  'APP_API_URL': 'https://softonix.org',
};

/// This repo's own app IDs, swapped for `<...>` placeholders in the brick.
/// Applied per file before the project name replacement. Each key must occur
/// exactly once, so the script fails if the source drifts.
const placeholderReplacements = {
  'codemagic.yaml': {
    'definitions:\n':
        '# Before the first build replace every <...> placeholder below with your\n'
        "# app's values. Step by step: docs/codemagic_setup.html.\n"
        'definitions:\n',
    '        APP_STORE_APPLE_ID: 6845422061\n':
        "        # App's numeric Apple ID: App Store Connect → the app →\n"
        '        # App Information → Apple ID, e.g. 1234567890\n'
        '        APP_STORE_APPLE_ID: <APP_STORE_APPLE_ID>\n',
    '        bundle_identifier: com.softonix.flutter-guidelines\n':
        '        # iOS bundle ID: PRODUCT_BUNDLE_IDENTIFIER in ios/Runner.xcodeproj,\n'
        '        # registered in Apple Developer, e.g. com.company.app-name\n'
        '        bundle_identifier: <BUNDLE_ID>\n',
    '        PACKAGE_NAME: com.softonix.flutter_guidelines\n':
        '        # Android application ID: applicationId in\n'
        '        # android/app/build.gradle.kts, e.g. com.company.app_name\n'
        '        PACKAGE_NAME: <PACKAGE_NAME>\n',
  },
  'docs/codemagic_setup.html': {
    "The values here are this template's; replace them with your app's and keep both sides identical.": "Values in angle brackets are placeholders in <code>codemagic.yaml</code>: replace them with your app's and keep both sides identical. The other names are suggestions; change them on both sides if you like.",
    '<td class="mono">com.softonix.flutter-guidelines</td>':
        '<td class="mono">&lt;BUNDLE_ID&gt;</td>',
    '<td class="mono">6845422061</td>':
        '<td class="mono">&lt;APP_STORE_APPLE_ID&gt;</td>',
    '<td class="mono">com.softonix.flutter_guidelines</td>':
        '<td class="mono">&lt;PACKAGE_NAME&gt;</td>',
  },
};

const mustacheOpen = '{{';
const escapedMustacheOpen = '{{=<% %>=}}{{<%={{ }}=%>';

void main() {
  if (!File('$brickPath/brick.yaml').existsSync()) {
    fail('$brickPath not found. Run this script from the project root.');
  }

  final files = listSourceFiles();

  final template = Directory(templatePath);
  if (template.existsSync()) template.deleteSync(recursive: true);
  template.createSync(recursive: true);

  files.forEach(copyToTemplate);
  envNames.forEach(writeEnvFile);

  stdout.writeln('Updated $templatePath (${files.length} files copied).');
}

List<String> listSourceFiles() {
  final missing = templateSources.where(
    (path) => FileSystemEntity.typeSync(path) == .notFound,
  );
  if (missing.isNotEmpty) {
    fail('Template sources not found: ${missing.join(', ')}');
  }

  final result = Process.runSync(
    'git',
    [
      'ls-files',
      '--cached',
      '--others',
      '--exclude-standard',
      '-z',
      '--',
      ...templateSources,
    ],
    stdoutEncoding: utf8,
    stderrEncoding: utf8,
  );
  if (result.exitCode != 0) fail('git ls-files failed: ${result.stderr}');

  return (result.stdout as String)
      .split('\x00')
      .where((path) => path.isNotEmpty && File(path).existsSync())
      .toList();
}

void copyToTemplate(String path) {
  final target = File('$templatePath/$path');
  target.parent.createSync(recursive: true);
  File(path).copySync(target.path);

  final content = tryReadText(target);
  if (content == null) return;

  final converted = toBrickFormat(withPlaceholders(path, content));
  if (converted != content) target.writeAsStringSync(converted);
}

String? tryReadText(File file) {
  try {
    return utf8.decode(file.readAsBytesSync());
  } on FormatException {
    return null;
  }
}

String withPlaceholders(String path, String content) {
  final replacements = placeholderReplacements[path];
  if (replacements == null) return content;

  var result = content;
  for (final MapEntry(key: from, value: to) in replacements.entries) {
    final count = from.allMatches(result).length;
    if (count != 1) {
      fail(
        '$path: expected "${from.trim()}" once, found $count. '
        'Update placeholderReplacements.',
      );
    }
    result = result.replaceFirst(from, to);
  }
  return result;
}

String toBrickFormat(String content) {
  return content
      .replaceAll(mustacheOpen, escapedMustacheOpen)
      .replaceAll(
        'FlutterGuidelinesApp',
        '{{#pascalCase}}{{project_name}}{{/pascalCase}}App',
      )
      .replaceAll('flutter_guidelines', '{{project_name}}');
}

void writeEnvFile(String envName) {
  final lines = File(envExamplePath).readAsLinesSync().map((line) {
    final separator = line.indexOf('=');
    if (separator == -1 || line.trimLeft().startsWith('#')) return line;

    final key = line.substring(0, separator).trim();
    final value = key == envNameKey
        ? envName
        : envTemplateValues[key] ??
              fail('No template value for $key. Add it to envTemplateValues.');

    return '$key=$value';
  });

  File(
    '$templatePath/.env.$envName',
  ).writeAsStringSync('${lines.join('\n')}\n');
}

Never fail(String message) {
  stderr.writeln(message);
  exit(1);
}
