import "dart:io";

import "package:mason_logger/mason_logger.dart";
import "package:mocktail/mocktail.dart";
import "package:pub_updater/pub_updater.dart";
import "package:solvro_config/src/command_runner.dart";
import "package:solvro_config/src/commands/commands.dart";
import "package:solvro_config/src/version.dart";
import "package:test/test.dart";
import "package:yaml/yaml.dart";

class _MockLogger extends Mock implements Logger {}

class _MockPubUpdater extends Mock implements PubUpdater {}

void main() {
  group("metrics", () {
    late Logger logger;
    late PubUpdater pubUpdater;
    late List<List<String>> forwarded;
    late SolvroConfigCommandRunner commandRunner;

    setUp(() {
      logger = _MockLogger();
      pubUpdater = _MockPubUpdater();
      when(
        () => pubUpdater.getLatestVersion(any()),
      ).thenAnswer((_) async => packageVersion);
      forwarded = [];
      commandRunner = SolvroConfigCommandRunner(
        logger: logger,
        pubUpdater: pubUpdater,
      )..addCommand(_TestMetricsCommand(logger, forwarded.add));
    });

    test("adds generated-code excludes to check-unused-files", () async {
      final result = await commandRunner.run([
        "test-metrics",
        "check-unused-files",
        "lib",
      ]);

      expect(result, ExitCode.success.code);
      expect(forwarded.single, [
        "check-unused-files",
        "lib",
        "--exclude",
        generatedCodeExcludeArg,
      ]);
    });

    for (final command in [
      "check-unused-code",
      "check-unnecessary-nullable",
      "check-unused-l10n",
    ]) {
      test("adds generated-code excludes to $command", () async {
        await commandRunner.run(["test-metrics", command, "lib"]);

        expect(forwarded.single, [
          command,
          "lib",
          "--exclude",
          generatedCodeExcludeArg,
        ]);
      });
    }

    test("keeps an --exclude passed by the user", () async {
      await commandRunner.run([
        "test-metrics",
        "check-unused-files",
        "lib",
        "--exclude={/**.g.dart}",
      ]);

      expect(forwarded.single, [
        "check-unused-files",
        "lib",
        "--exclude={/**.g.dart}",
      ]);
    });

    test("forwards other commands and flags unchanged", () async {
      await commandRunner.run(["test-metrics", "analyze", "lib", "--help"]);

      expect(forwarded.single, ["analyze", "lib", "--help"]);
    });

    test("is registered on the command runner", () {
      expect(
        SolvroConfigCommandRunner().commands.keys,
        containsAll(<String>["install", "metrics", "update"]),
      );
    });
  });

  test("exclude arg is absolute for patterns matching anywhere", () {
    expect(generatedCodeExcludeArg, startsWith("{/**/*.g.dart,"));
    expect(generatedCodeExcludeArg, contains(",lib/gen/**,"));
  });

  test("generatedCodeExcludes match metrics-exclude in metrics.yaml", () {
    final yaml =
        loadYaml(File("lib/metrics.yaml").readAsStringSync()) as YamlMap;
    final metricsExclude =
        (yaml["dart_code_linter"] as YamlMap)["metrics-exclude"] as YamlList;

    expect(
      metricsExclude.where((pattern) => pattern != "test/**"),
      unorderedEquals(generatedCodeExcludes),
    );
  });
}

/// [MetricsCommand] that records the forwarded args instead of running
/// dart_code_linter (which would exit the test process).
class _TestMetricsCommand extends MetricsCommand {
  _TestMetricsCommand(Logger logger, void Function(List<String>) onRun)
    : super(logger: logger, runMetrics: (args) async => onRun(args));

  @override
  String get name => "test-metrics";
}
