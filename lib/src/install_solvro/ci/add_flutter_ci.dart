import "dart:io";

import "package:mason_logger/mason_logger.dart";
import "package:path/path.dart" as p;

import "add_ci_if_not_exist.dart";

void addFlutterCI(Logger logger, {Directory? root}) {
  const workflowContent = '''
name: CI

on:
  push:
    branches:
      - main
  pull_request:
    branches: [ "**" ]

jobs:
  build:
    runs-on: ubuntu-latest

    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          channel: "stable"
          flutter-version-file: pubspec.yaml
          
      - run: flutter --version

      - name: Install dependencies
        run: flutter pub get
        
      - name: Remove lib/l10n directory
        run: rm -rf lib/l10n/*.dart

      - name: Verify formatting
        run: dart format --output=none --set-exit-if-changed .
      
      - name: Regenerate the localization files
        run: flutter gen-l10n

      - name: Example .env
        run: cp example.env .env

      - name: generate files
        run: dart run build_runner build

      - name: Check unused files
        run: dart run solvro_config metrics check-unused-files lib

      - name: Check unused code
        run: dart run solvro_config metrics check-unused-code lib

      - name: Check unnecessary nullable parameters
        run: dart run solvro_config metrics check-unnecessary-nullable lib

      - name: Validate dependencies
        run: dart run dependency_validator

      - name: Analyze project source
        run: flutter analyze --fatal-infos

      - name: Flutter tests
        run: flutter test
  ''';

  addCI(logger, "flutter_ci", workflowContent, root: root);
  File(
    p.normalize(p.join(root?.path ?? ".", "example.env")),
  ).createSync(recursive: true);
}
