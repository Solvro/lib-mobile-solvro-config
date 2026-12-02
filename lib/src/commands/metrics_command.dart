import "package:args/args.dart";
import "package:args/command_runner.dart";
import "package:dart_code_linter/cli_runner.dart" as dcl;
import "package:mason_logger/mason_logger.dart";

typedef MetricsRunner = Future<void> Function(List<String> args);

/// Generated code skipped by the unused-files / unused-code checks.
///
/// Keep in sync with `metrics-exclude` in `lib/metrics.yaml` (checked by a
/// test). Patterns starting with `**/` match anywhere, the rest are relative
/// to the package root.
const generatedCodeExcludes = [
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
  "**/build/**",
];

/// [generatedCodeExcludes] in the `--exclude` format of `dart_code_linter`,
/// which joins every pattern to the root folder unless it starts with `/`.
String get generatedCodeExcludeArg =>
    "{${generatedCodeExcludes.map((pattern) => pattern.startsWith("**/") ? "/$pattern" : pattern).join(",")}}";

const _commandsWithExclude = {
  "check-unused-files",
  "check-unused-code",
  "check-unnecessary-nullable",
  "check-unused-l10n",
};

/// {@template metrics_command}
/// Forwards to the `metrics` CLI of `dart_code_linter`, bundled with
/// solvro_config.
///
/// The `check-*` commands ignore `analyzer: exclude` from
/// `analysis_options.yaml`, so this command passes [generatedCodeExcludes]
/// as `--exclude` unless one is given.
/// {@endtemplate}
class MetricsCommand extends Command<int> {
  /// {@macro metrics_command}
  MetricsCommand({required this.logger, MetricsRunner? runMetrics})
    : _runMetrics = runMetrics ?? _runDartCodeLinter;

  final Logger logger;
  final MetricsRunner _runMetrics;

  static Future<void> _runDartCodeLinter(List<String> args) =>
      dcl.CliRunner().run(args);

  @override
  String get name => "metrics";

  @override
  String get description =>
      "Run dart_code_linter metrics (analyze, check-unused-files, "
      "check-unused-code, check-unnecessary-nullable, ...) with Solvro "
      "defaults.";

  @override
  String get invocation =>
      "solvro_config metrics <command> [arguments] <directories>";

  @override
  final argParser = ArgParser.allowAnything();

  @override
  Future<int> run() async {
    final args = withDefaultExcludes(argResults?.rest ?? const []);
    logger.detail("Running dart_code_linter metrics ${args.join(" ")}");
    // dart_code_linter exits the process itself with its own exit code.
    await _runMetrics(args);
    return ExitCode.success.code;
  }

  /// Adds the generated-code `--exclude` to the `check-*` commands, unless
  /// [args] already set one.
  static List<String> withDefaultExcludes(List<String> args) {
    if (args.isEmpty || !_commandsWithExclude.contains(args.first)) {
      return args;
    }
    final hasExclude = args.any(
      (arg) => arg == "--exclude" || arg.startsWith("--exclude="),
    );
    return hasExclude ? args : [...args, "--exclude", generatedCodeExcludeArg];
  }
}
