import "dart:io";

import "package:glob/glob.dart";
import "package:glob/list_local_fs.dart";
import "package:mason_logger/mason_logger.dart";
import "package:path/path.dart" as p;
import "package:yaml/yaml.dart";

import "utils/add_if_not_exist.dart";

const dependencyValidatorConfigFileName = "dart_dependency_validator.yaml";

/// Default `dependency_validator` config.
///
/// `dependency_validator` reads it only from the package root (it has no
/// `include:`), so the installer copies it into every package.
const dependencyValidatorConfigTemplate = """
# Config for `dart run dependency_validator` (bundled with solvro_config).
# https://pub.dev/packages/dependency_validator

# Pinned versions are fine in apps (and Serverpod requires exact pins).
allow_pins: true

exclude:
  - "build/**"
  - "**/build/**"

ignore:
  # Required by every Flutter app, even when only material_ui is imported.
  - flutter
  # Asset-only packages (fonts, icons).
  - cupertino_icons
  # Used only as executables, builders or analyzer plugins, which the
  # validator would otherwise report as unused.
  - build_runner
  - build_version
  - freezed
  - json_serializable
  - riverpod_generator
  - riverpod_lint
  - custom_lint
  - go_router_builder
  - zenrouter_generator
  - flutter_gen_runner
  - slang_build_runner
  - envied_generator
  - retrofit_generator
  - husky
  - lint_staged
  - commitlint_cli
  - flutter_launcher_icons
  - flutter_native_splash
  - solvro_config
  - total_lints
""";

/// Writes [dependencyValidatorConfigFileName] to [root] and, when [root] is a
/// pub workspace root, to every workspace member. Existing files are kept.
void addDependencyValidatorConfig(Logger logger, {Directory? root}) {
  final rootDir = root ?? Directory(".");
  for (final packageDir in [rootDir, ...workspaceMembers(rootDir)]) {
    addIfNotExist(
      logger,
      File(
        p.normalize(p.join(packageDir.path, dependencyValidatorConfigFileName)),
      ),
      dependencyValidatorConfigTemplate,
    );
  }
}

/// Directories of the `workspace:` members declared in [root]'s
/// `pubspec.yaml` (glob entries are expanded). Empty if it isn't a workspace.
List<Directory> workspaceMembers(Directory root) {
  final pubspec = File(p.join(root.path, "pubspec.yaml"));
  if (!pubspec.existsSync()) return [];
  final Object? yaml;
  try {
    yaml = loadYaml(pubspec.readAsStringSync());
  } on YamlException {
    return [];
  }
  if (yaml is! YamlMap) return [];
  final workspace = yaml["workspace"];
  if (workspace is! YamlList) return [];

  final members = <Directory>[];
  for (final entry in workspace.whereType<String>()) {
    final glob = Glob(entry);
    final matches = glob.listSync(root: root.path).whereType<Directory>();
    final candidates = matches.isEmpty
        ? [Directory(p.join(root.path, entry))]
        : matches;
    members.addAll(
      candidates.where(
        (dir) => File(p.join(dir.path, "pubspec.yaml")).existsSync(),
      ),
    );
  }
  return members;
}
