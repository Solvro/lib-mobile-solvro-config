# Solvro Dart Config

---

## Getting Started 🚀 - Installation

```sh
dart pub add dev:solvro_config
dart run solvro_config install
```

## Usage

```sh
# Install config for an app
$ solvro_config install

# Install config for a package
$ solvro_config install --package

# Code metrics and unused code (dart_code_linter)
$ solvro_config metrics analyze lib
$ solvro_config metrics check-unused-files lib
$ solvro_config metrics check-unused-code lib
$ solvro_config metrics check-unnecessary-nullable lib

# Show CLI version
$ solvro_config --version

# Show usage help
$ solvro_config --help
```

Run the commands with `dart run solvro_config ...` when the package is only a
dev dependency.

`solvro_config install` writes these files, skipping any that already exist:

- `analysis_options.yaml`
- `commitlint.yaml`
- `dart_dependency_validator.yaml`, also in every pub workspace member
- the GitHub workflows, including Flutter CI with unused-code, nullable-parameter and dependency checks
- `.github/dependabot.yaml`

## Metrics and unused code

[`dart_code_linter`](https://pub.dev/packages/dart_code_linter) comes with
`solvro_config`, so you don't add it to your `pubspec.yaml`.

`app.yaml` and `package.yaml` include
[`metrics.yaml`](lib/metrics.yaml). It sets the metric thresholds
(cyclomatic complexity, lines of code, number of parameters, maximum nesting)
and excludes generated code: `*.g.dart`, `*.freezed.dart`, `*.gform.dart`,
`*.gen.dart`, `routes.zen.dart`, `lib/i18n/*.g.dart`, `lib/gen/**`,
Serverpod's `generated/` and `lib/migrations/`, and `build/`. To override a
threshold, set it in your `analysis_options.yaml`:

```yaml
include: package:solvro_config/app.yaml

dart_code_linter:
  metrics:
    number-of-parameters: 8
```

```sh
dart run solvro_config metrics analyze lib
dart run solvro_config metrics check-unused-files lib
dart run solvro_config metrics check-unused-code lib
dart run solvro_config metrics check-unnecessary-nullable lib
```

`check-unnecessary-nullable` reports nullable parameters (`String?`) that
never receive `null` at any call site, so they can be made non-nullable.

`solvro_config metrics` passes its arguments straight to
`dart_code_linter`'s `metrics` CLI. The `check-*` commands don't read excludes
from `analysis_options.yaml`, so for those the wrapper adds the generated-code
patterns as `--exclude`. If you pass your own `--exclude`, it replaces the
default.
`dart run dart_code_linter:metrics ...` also works, but without those
excludes.

Pass every directory that has entry points, for example
`check-unused-files lib bin` for a Serverpod server. Otherwise files used only
from `bin/` are reported as unused.

### Unused translations

`check-unused-l10n` reports translations that are never used. It isn't in the
generated CI, because with `flutter gen-l10n` it gives false positives
(checked with dart_code_linter 4.4.5):

- it doesn't see `AppLocalizations.of(context)!.key` or a
  `context.l10n.key` extension getter, only a local variable
  (`final l10n = AppLocalizations.of(context)!; l10n.key`)
- it always reports the generated `delegate` and `localeName`

To try it anyway:

```sh
dart run solvro_config metrics check-unused-l10n lib --class-pattern '^AppLocalizations$'
```

## Dependency validation

[`dependency_validator`](https://pub.dev/packages/dependency_validator) also
comes with `solvro_config`:

```sh
dart run dependency_validator
```

It reports missing, unused, under-promoted and over-promoted dependencies, and
reads `dart_dependency_validator.yaml` from the package root. The file that
`solvro_config install` writes:

- ignores packages used only as executables, builders or analyzer plugins:
  `build_runner`, the `*_generator` packages, `riverpod_lint`, `husky`,
  `lint_staged`, `commitlint_cli`, `flutter_launcher_icons` and similar
- ignores `flutter` and `cupertino_icons`
- allows pinned versions, which Serverpod requires

Add your own entries under `ignore:`.

## Pub workspaces

Run `solvro_config install` in the workspace root. It writes
`dart_dependency_validator.yaml` to the root and to every `workspace:` member.

`dependency_validator` checks the root and every member when it runs from the
root. Workspace siblings, such as `my_client` used by `my_flutter`, count as
normal dependencies:

```sh
dart run dependency_validator              # root and all members
dart run dependency_validator -C my_flutter # one member
```

Run the metrics commands in each member's directory. The exclude patterns are
relative to the directory they run in:

```sh
(cd my_flutter && dart run solvro_config metrics check-unused-files lib)
(cd my_server && dart run solvro_config metrics check-unused-files lib bin)
```

With [melos](https://pub.dev/packages/melos):

```sh
melos exec --dir-exists=lib -- dart run solvro_config metrics check-unused-files lib
melos exec --dir-exists=lib -- dart run solvro_config metrics check-unused-code lib
melos exec --dir-exists=lib -- dart run solvro_config metrics check-unnecessary-nullable lib
```

## Haptic feedback

The `add_haptic_feedback_on_user_interaction` rule accepts custom haptic wrappers in `analysis_options.yaml`:

```yaml
plugins:
  solvro_config:
    version: ^1.8.0
    haptic_wrappers:
      - HapticFeedback.
      - AppHaptics.
```

Reusable widgets that trigger haptics internally can be listed as haptic-owning widgets. Callback arguments passed to these widgets will not be reported by the `add_haptic_feedback_on_user_interaction` rule, and will be actively rejected by the `avoid_haptic_feedback_in_haptic_owning_widget` rule, so callers can keep callbacks business-only:

```yaml
plugins:
  solvro_config:
    version: ^1.8.0
    haptic_owning_widgets:
      - MySplashTile
      - WideTileCard
```
