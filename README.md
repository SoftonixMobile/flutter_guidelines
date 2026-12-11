# flutter_guidelines

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://flutter.dev/docs/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://flutter.dev/docs/cookbook)

For help getting started with Flutter, view our
[online documentation](https://flutter.dev/docs), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Updating the `stx_project_template` brick

Run from the project root:

```
dart run flutter_guidelines:update_guidelines_brick
# or, if pub resolution fails: fvm dart bin/update_guidelines_brick.dart
```

The script (`bin/update_guidelines_brick.dart`) wipes `bricks/stx_project_template/__brick__` and copies every git-tracked file listed in `templateSources` into it, then:

- escapes `{{` and replaces `flutter_guidelines` / `FlutterGuidelinesApp` with the `project_name` variable;
- writes `.env.dev` / `.env.prod` from `.env.example` and `envTemplateValues`;
- swaps this repo's own app IDs for placeholders (`placeholderReplacements`):

| File | Placeholder | Fill in with |
|---|---|---|
| `codemagic.yaml` | `<APP_STORE_APPLE_ID>` | App Store Connect → the app → App Information → Apple ID |
| `codemagic.yaml` | `<BUNDLE_ID>` | iOS `PRODUCT_BUNDLE_IDENTIFIER` |
| `codemagic.yaml` | `<PACKAGE_NAME>` | Android `applicationId` |

  The same placeholders appear in `docs/codemagic_setup.html`. Codemagic names derived from the project name (`<project_name>_asc`, `<project_name>_upload`) stay as they are. If an ID in `codemagic.yaml` changes, update `placeholderReplacements` too: the script fails when a value to replace isn't found exactly once.

To ship a new file or folder in the brick, add it to `templateSources`. Then add an entry to `bricks/stx_project_template/CHANGELOG.md` and bump `version` in `brick.yaml`.
