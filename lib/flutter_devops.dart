/// Flutter DevOps Toolkit.
///
/// Provides CI/CD automation, environment management,
/// release automation and architecture audits.
library;

import 'src/core/cli_app.dart';

/// Enterprise Flutter DevOps toolkit entry point.
///
/// Wraps the underlying CLI command runner so the toolkit can be invoked
/// programmatically, in addition to running it from the `flutter_devops`
/// executable.
class FlutterDevops {
  final FlutterDevopsCli _cli = FlutterDevopsCli();

  /// Creates a [FlutterDevops] instance.
  FlutterDevops();

  /// Runs the configured DevOps workflow for the given command-line
  /// [arguments] and returns the resulting process exit code.
  Future<int> run(List<String> arguments) => _cli.run(arguments);
}
