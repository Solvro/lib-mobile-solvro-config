import "dart:io";

import "package:mason_logger/mason_logger.dart";
import "package:mocktail/mocktail.dart";
import "package:path/path.dart" as p;
import "package:solvro_config/src/install_solvro/add_dependency_validator.dart";
import "package:solvro_config/src/install_solvro/add_linter.dart";
import "package:solvro_config/src/install_solvro/ci/add_flutter_ci.dart";
import "package:test/test.dart";
import "package:yaml/yaml.dart";

class _MockLogger extends Mock implements Logger {}

void main() {
  late Directory root;
  late Logger logger;

  setUp(() {
    root = Directory.systemTemp.createTempSync("solvro_config_install_");
    logger = _MockLogger();
  });

  tearDown(() => root.deleteSync(recursive: true));

  File fileIn(String relativePath) => File(p.join(root.path, relativePath));

  void writeFile(String relativePath, String content) => fileIn(relativePath)
    ..createSync(recursive: true)
    ..writeAsStringSync(content);

  group("analysis_options.yaml", () {
    test("is written with a single include", () {
      addLinter("app", logger, root: root);

      final yaml = loadYaml(fileIn("analysis_options.yaml").readAsStringSync());
      // dependency_validator 5.x crashes on a list `include:`.
      expect((yaml as YamlMap)["include"], "package:solvro_config/app.yaml");
    });

    test("is not overwritten when it already exists", () {
      const existing = "include: package:solvro_config/package.yaml\n";
      writeFile("analysis_options.yaml", existing);

      addLinter("app", logger, root: root);

      expect(fileIn("analysis_options.yaml").readAsStringSync(), existing);
    });
  });

  test("app.yaml and package.yaml include metrics.yaml", () {
    for (final name in ["app", "package"]) {
      final yaml =
          loadYaml(File("lib/$name.yaml").readAsStringSync()) as YamlMap;
      expect(yaml["include"], contains("./metrics.yaml"), reason: name);
    }
  });

  group("dart_dependency_validator.yaml", () {
    test("is written to a single package", () {
      writeFile("pubspec.yaml", "name: app\n");

      addDependencyValidatorConfig(logger, root: root);

      final file = fileIn(dependencyValidatorConfigFileName);
      expect(file.readAsStringSync(), dependencyValidatorConfigTemplate);
      final ignore = (loadYaml(file.readAsStringSync()) as YamlMap)["ignore"];
      expect(
        ignore,
        containsAll(<String>[
          "build_runner",
          "riverpod_generator",
          "riverpod_lint",
          "husky",
          "lint_staged",
          "commitlint_cli",
          "flutter_launcher_icons",
        ]),
      );
    });

    test("is not overwritten when it already exists", () {
      const existing = "ignore:\n  - my_package\n";
      writeFile("pubspec.yaml", "name: app\n");
      writeFile(dependencyValidatorConfigFileName, existing);

      addDependencyValidatorConfig(logger, root: root);

      expect(
        fileIn(dependencyValidatorConfigFileName).readAsStringSync(),
        existing,
      );
    });

    test("is written to the workspace root and every member", () {
      writeFile("pubspec.yaml", """
name: workspace_root
workspace:
  - app_flutter
  - packages/*
""");
      writeFile("app_flutter/pubspec.yaml", "name: app_flutter\n");
      writeFile("packages/client/pubspec.yaml", "name: client\n");
      writeFile("packages/server/pubspec.yaml", "name: server\n");
      const existing = "ignore: []\n";
      writeFile("packages/server/$dependencyValidatorConfigFileName", existing);

      addDependencyValidatorConfig(logger, root: root);

      for (final dir in ["", "app_flutter", "packages/client"]) {
        expect(
          fileIn(
            p.join(dir, dependencyValidatorConfigFileName),
          ).readAsStringSync(),
          dependencyValidatorConfigTemplate,
          reason: "config in '$dir'",
        );
      }
      expect(
        fileIn(
          "packages/server/$dependencyValidatorConfigFileName",
        ).readAsStringSync(),
        existing,
      );
    });
  });

  group("Flutter CI", () {
    const workflowPath = ".github/workflows/flutter_ci.yaml";

    test("runs unused code and dependency checks after build_runner", () {
      addFlutterCI(logger, root: root);

      final yaml = loadYaml(fileIn(workflowPath).readAsStringSync()) as YamlMap;
      final steps = ((yaml["jobs"] as YamlMap)["build"] as YamlMap)["steps"];
      final runs = [
        for (final step in steps as YamlList) (step as YamlMap)["run"],
      ];
      int indexOfRun(String command) => runs.indexOf(command);

      final buildRunner = indexOfRun("dart run build_runner build");
      final unusedFiles = indexOfRun(
        "dart run solvro_config metrics check-unused-files lib",
      );
      final unusedCode = indexOfRun(
        "dart run solvro_config metrics check-unused-code lib",
      );
      final unnecessaryNullable = indexOfRun(
        "dart run solvro_config metrics check-unnecessary-nullable lib",
      );
      final deps = indexOfRun("dart run dependency_validator");

      expect(buildRunner, isNonNegative);
      expect(unusedFiles, greaterThan(buildRunner));
      expect(unusedCode, greaterThan(unusedFiles));
      expect(unnecessaryNullable, greaterThan(unusedCode));
      expect(deps, greaterThan(unnecessaryNullable));
    });

    test("does not overwrite existing workflow and example.env", () {
      const existingWorkflow = "name: My CI\n";
      const existingEnv = "API_URL=https://example.com\n";
      writeFile(workflowPath, existingWorkflow);
      writeFile("example.env", existingEnv);

      addFlutterCI(logger, root: root);

      expect(fileIn(workflowPath).readAsStringSync(), existingWorkflow);
      expect(fileIn("example.env").readAsStringSync(), existingEnv);
    });
  });

  test("metrics.yaml shipped with the package sets thresholds", () {
    final yaml =
        loadYaml(File("lib/metrics.yaml").readAsStringSync()) as YamlMap;
    final dcl = yaml["dart_code_linter"] as YamlMap;

    expect(
      (dcl["metrics"] as YamlMap).keys,
      containsAll(<String>[
        "cyclomatic-complexity",
        "source-lines-of-code",
        "number-of-parameters",
        "maximum-nesting-level",
      ]),
    );
    expect(
      dcl["metrics-exclude"],
      containsAll(<String>[
        "**/*.g.dart",
        "**/*.freezed.dart",
        "**/*.gform.dart",
        "**/*.gen.dart",
        "**/routes.zen.dart",
        "lib/i18n/*.g.dart",
        "lib/gen/**",
        "**/generated/**",
        "lib/migrations/**",
        "build/**",
      ]),
    );
  });
}
