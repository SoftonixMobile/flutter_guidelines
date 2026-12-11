# Flutter Flavors — Codemagic (`codemagic.yaml`)

Read this only if the project has a `codemagic.yaml` at its root. Do it after the Dart, Android and iOS flavor setup, since the workflows build with `--flavor` and `-t lib/main_<flavor>.dart`.

## Table of Contents
1. [Rules](#rules)
2. [Ask before editing](#ask-before-editing)
3. [Steps](#steps)
4. [Example: dev + prod](#example-dev--prod)
5. [Codemagic UI checklist for the user](#codemagic-ui-checklist-for-the-user)

---

## Rules

- **One workflow per flavor per platform**: `ios-dev`, `ios-prod`, `android-dev`, `android-prod`. Never one workflow that builds several flavors.
- **Environment variables go in one group per flavor**, named after the flavor: `dev`, `prod` (`staging`, ...). Each group holds the same keys (`ENV_FILE`, and anything else that differs per flavor), so the shared scripts stay identical and only the group changes. A workflow lists only its own flavor's group plus shared groups (e.g. `google_play_credentials`). A project without flavors already keeps its env in a `prod` group: keep it for the prod workflows and add `dev` (and others) next to it. If the group has another name, replace it with `prod` in every workflow.
- **Per-flavor values that are not secret** go in the workflow's `vars`: `FLAVOR`, `APP_STORE_APPLE_ID`, `PACKAGE_NAME`. `ios_signing.bundle_identifier` must be a literal per workflow.
- **Each flavor and platform has its own tag pattern**, so one tag never starts every workflow. `vX.Y.Z-<flavor>` builds that flavor on both platforms, `vX.Y.Z-ios-<flavor>` / `vX.Y.Z-android-<flavor>` on one. Every flavor has a suffix, prod included (`v1.2.3-prod`); a plain `v1.2.3` starts nothing. Each flavor has one shared pattern anchor in `definitions` (`&<flavor>_shared_tag`: `v+([0-9]).+([0-9]).+([0-9])-<flavor>`), and each workflow's `triggering` lists it plus its own platform pattern (`v+([0-9]).+([0-9]).+([0-9])-ios-<flavor>`). Use `+([0-9])`, never `*`: `*` also matches `-`, so `v*.*.*-dev` would match `v1.2.3-android-dev` and start the iOS workflow too. YAML can't merge lists, so `triggering` is written in each workflow; only the shared pattern item is an anchor. The existing `Resolve version` script drops everything after the first `-`, so `v1.2.0-ios-dev` builds version `1.2.0`.
- **Build numbers are read per app**: each flavor has its own bundle/application ID, so TestFlight and Google Play lookups use that flavor's `APP_STORE_APPLE_ID` / `PACKAGE_NAME`.
- **Keep shared steps shared**: put the step lists in `definitions` as anchors that use `$FLAVOR`, and point each workflow's `scripts` at them. Do not copy the scripts into every workflow.
- Extend what is there: keep instance types, Xcode version, caching, publishing, notifications and comments as they are. Change only what flavors require.

## Ask before editing

Ask in one AskUserQuestion call, only for values you cannot read from the project:

1. **App Store Apple ID per flavor**: the numeric ID of each App Store Connect app (a dev bundle ID needs its own app record). The current `APP_STORE_APPLE_ID` usually belongs to prod.
2. **Tag scheme**:
   - `v1.2.3-dev` / `v1.2.3-prod` → both platforms, `v1.2.3-ios-dev` / `v1.2.3-android-prod` → one platform (Recommended)
   - Other (please specify)
3. **Store upload for non-prod flavors**: same as prod (TestFlight / Play `internal`) (Recommended), or build artifacts only.

## Steps

1. Read the whole `codemagic.yaml`. Note the anchors, groups, `vars`, signing references, publishing and any commented-out workflows.
2. **Triggering**: next to `&prod_shared_tag` add one shared pattern anchor per other flavor (`&dev_shared_tag`). Each workflow's inline `triggering` lists its flavor's shared tag plus its own platform pattern (`-ios-dev`, `-android-prod`), as in the Rules.
3. **Write .env**: keep the script (it decodes `ENV_FILE` and checks every key of `.env.example`), and add a check that the decoded file's `ENV` equals `$FLAVOR`, so a wrong group fails the build early.
4. **Build steps**: move each platform's step list into `definitions` (`ios_scripts: &ios_scripts`, `android_scripts: &android_scripts`) and change the build commands:
   - add `--flavor="$FLAVOR"` and `-t "lib/main_$FLAVOR.dart"` (skip `-t` if the user chose a single entry point)
   - write symbols per flavor: `--split-debug-info="build/symbols/ios-$FLAVOR"`
5. **Workflows**: replace `ios-workflow` / `android-workflow` with one workflow per flavor. Each sets `name` (`IOS Dev`), `vars.FLAVOR`, its own group, its own IDs, its own triggering, and `scripts: *ios_scripts` / `*android_scripts`.
6. **Android signing**: one upload keystore can sign every flavor; keep the same `android_signing` reference unless the user has one per flavor.
7. **Artifacts**: `build/**/outputs/**/*.aab` and `build/**/outputs/**/mapping.txt` already match flavored paths (`bundle/devRelease/app-dev-release.aab`). Keep `build/symbols/**`.
8. **Commented-out workflows** (e.g. `android-aab-only-workflow`): update them the same way so they work when uncommented: per-flavor names, groups, `--flavor`, `-t`.
9. Check the YAML parses: `ruby -ryaml -e 'puts YAML.load_file("codemagic.yaml")["workflows"].keys'` (stock macOS Ruby; on Ruby 3.1+ add `aliases: true`). It should list one workflow per flavor per platform.
10. Give the user the [UI checklist](#codemagic-ui-checklist-for-the-user).

## Example: dev + prod

Based on a project whose `codemagic.yaml` had `ios-workflow` and `android-workflow` (inline `triggering` per workflow: `*prod_shared_tag` plus `-ios-prod` / `-android-prod`), a `prod` group with `ENV_FILE`, and the `Resolve version` script. Keep the project's own values (instance type, Xcode, integration names, IDs).

```yaml
definitions:
  # Tags: v1.2.3-<flavor> builds both platforms, v1.2.3-ios-<flavor> / v1.2.3-android-<flavor> only one.
  # Each workflow's triggering lists its flavor's shared pattern plus its own platform pattern.
  # "+([0-9])" matches digits only, so "-dev" never matches "v1.2.3-ios-dev".
  dev_shared_tag: &dev_shared_tag
    pattern: "v+([0-9]).+([0-9]).+([0-9])-dev" # both platforms
    include: true
  prod_shared_tag: &prod_shared_tag
    pattern: "v+([0-9]).+([0-9]).+([0-9])-prod" # both platforms
    include: true
  scripts:
    - &write_env
      name: Write .env
      script: |
        set -euo pipefail
        # .env from ENV_FILE (secret in the flavor's group: dev / prod): the whole file base64-encoded, e.g. `base64 -i .env.prod | pbcopy`
        [ -n "${ENV_FILE:-}" ] || { echo "ENV_FILE missing or empty in group $FLAVOR"; exit 1; }
        printf '%s' "$ENV_FILE" | base64 --decode | tr -d '\r' > .env
        missing=""
        for key in $(grep -oE '^[A-Za-z_][A-Za-z0-9_]*' .env.example); do
          grep -qE "^${key}=.+" .env || missing="$missing $key"
        done
        [ -z "$missing" ] || { echo "Missing or empty in ENV_FILE:$missing"; exit 1; }
        grep -qE "^ENV=['\"]?${FLAVOR}['\"]?$" .env || { echo "ENV in ENV_FILE is not '$FLAVOR': check the group"; exit 1; }
    - &resolve_version
      # unchanged
    - &get_packages
      name: Get packages
      script: flutter pub get
  ios_scripts: &ios_scripts
    - *write_env
    - *resolve_version
    - name: Get build number from TestFlight
      script: |
        # unchanged: uses $APP_STORE_APPLE_ID, which is now per flavor
    - name: Set up code signing
      script: xcode-project use-profiles
    - *get_packages
    - name: Build signed IPA
      script: |
        set -euo pipefail
        flutter build ipa --release \
          --flavor="$FLAVOR" \
          -t "lib/main_$FLAVOR.dart" \
          --obfuscate \
          --split-debug-info="build/symbols/ios-$FLAVOR" \
          --build-name="$VERSION" \
          --build-number="$BUILD_NR" \
          --export-options-plist=/Users/builder/export_options.plist \
          --dart-define-from-file=.env
  android_scripts: &android_scripts
    - *write_env
    - *resolve_version
    - name: Set up key.properties
      script: |
        # unchanged
    - name: Get versionCode from Google Play
      script: |
        # unchanged: uses $PACKAGE_NAME, which is now per flavor
    - *get_packages
    - name: Build signed AAB
      script: |
        set -euo pipefail
        flutter build appbundle --release \
          --flavor="$FLAVOR" \
          -t "lib/main_$FLAVOR.dart" \
          --obfuscate \
          --split-debug-info="build/symbols/android-$FLAVOR" \
          --build-name="$VERSION" \
          --build-number="$VERSION_CODE" \
          --dart-define-from-file=.env

workflows:
  ios-dev:
    name: IOS Dev
    instance_type: mac_mini_m2
    integrations:
      app_store_connect: flutter_guidelines_asc
    environment:
      flutter: fvm
      xcode: "27.3"
      groups:
        - dev # ENV_FILE: base64
      vars:
        FLAVOR: dev
        APP_STORE_APPLE_ID: 1111111111 # dev app in App Store Connect
      ios_signing:
        distribution_type: app_store
        bundle_identifier: com.example.app.dev
    triggering:
      events:
        - tag
      tag_patterns:
        - *dev_shared_tag
        - pattern: "v+([0-9]).+([0-9]).+([0-9])-ios-dev" # this platform only
          include: true
    cache:
      cache_paths:
        - $HOME/.pub-cache
    scripts: *ios_scripts
    artifacts:
      - build/ios/ipa/*.ipa
      - /tmp/xcodebuild_logs/*.log
      - build/symbols/**
    publishing:
      app_store_connect:
        auth: integration
        submit_to_app_store: false
  ios-prod:
    # same as ios-dev, with:
    name: IOS Prod
    environment:
      groups:
        - prod
      vars:
        FLAVOR: prod
        APP_STORE_APPLE_ID: 2222222222
      ios_signing:
        distribution_type: app_store
        bundle_identifier: com.example.app
    triggering:
      events:
        - tag
      tag_patterns:
        - *prod_shared_tag
        - pattern: "v+([0-9]).+([0-9]).+([0-9])-ios-prod" # this platform only
          include: true
  android-dev:
    name: Android Dev
    instance_type: mac_mini_m2
    environment:
      flutter: fvm
      groups:
        - dev
        - google_play_credentials
      vars:
        FLAVOR: dev
        PACKAGE_NAME: com.example.app.dev
      android_signing:
        - flutter_guidelines_upload
    triggering:
      events:
        - tag
      tag_patterns:
        - *dev_shared_tag
        - pattern: "v+([0-9]).+([0-9]).+([0-9])-android-dev" # this platform only
          include: true
    cache:
      cache_paths:
        - $HOME/.pub-cache
        - $HOME/.gradle/caches
    scripts: *android_scripts
    artifacts:
      - build/**/outputs/**/*.aab
      - build/**/outputs/**/mapping.txt
      - build/symbols/**
    publishing:
      google_play:
        credentials: $GOOGLE_PLAY_SERVICE_ACCOUNT_CREDENTIALS
        track: internal
  android-prod:
    # same as android-dev, with: name Android Prod, group prod, FLAVOR prod,
    # PACKAGE_NAME com.example.app, triggering: *prod_shared_tag + "-android-prod" pattern
```

In the real file, write every workflow out in full: the `# same as` comments above only shorten the example. YAML merge keys (`<<:`) are shallow, so they cannot override one key inside `environment`; don't use them for workflows.

Android IDs: the dev package is the base ID plus `applicationIdSuffix` (`com.example.app` + `.dev`). Android and iOS base IDs can differ (`com.example.flutter_app` vs `com.example.flutter-app`): read each from the project.

## Codemagic UI checklist for the user

Tell the user what to do outside the repo:

1. **Environment variables**: create groups `dev` and `prod` (one per flavor). In each, add `ENV_FILE` (secure) = `base64 -i .env.<flavor>`. Move any other per-flavor variables there. If `prod` already exists, only add `dev`. If the env was in a group with another name, create `prod` with its values and delete the old group.
2. **iOS**: register each flavor's bundle ID in the Apple Developer portal, create its App Store Connect app (its Apple ID goes in `APP_STORE_APPLE_ID`), and make sure Codemagic can fetch an App Store profile for it (Code signing identities → iOS provisioning profiles, or automatic fetching through the integration).
3. **Android**: create a Google Play app for each flavor's package, give the service account access to it, and upload its first AAB by hand (the API can't create the first release; the "Get versionCode" step fails until then).
4. **Releasing**: `git tag v1.2.0-dev && git push origin v1.2.0-dev` builds dev on both platforms; `v1.2.0-prod` builds prod. For one platform add it before the flavor: `v1.2.0-ios-dev`, `v1.2.0-android-prod`. A plain `v1.2.0` starts nothing.
