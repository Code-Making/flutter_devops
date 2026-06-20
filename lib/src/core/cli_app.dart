import 'package:args/command_runner.dart';

import '../commands/architecture/architecture_command.dart';
import '../commands/dashboard/dashboard_command.dart';
import '../commands/deploy/deploy_command.dart';
import '../commands/deps/deps_command.dart';
import '../commands/env/env_command.dart';
import '../commands/firebase/firebase_command.dart';
import '../commands/flavor/flavor_command.dart';
import '../commands/git/git_command.dart';
import '../commands/github/github_command.dart';
import '../commands/release/release_command.dart';
import '../commands/security/security_command.dart';
import '../commands/version/version_command.dart';

class FlutterDevopsCli {
  FlutterDevopsCli() {
    _runner =
        CommandRunner<int>(
            'flutter_devops',
            'Enterprise Flutter DevOps Toolkit for CI/CD, architecture analysis, and release automation.',
          )
          ..addCommand(EnvCommand())
          ..addCommand(GithubCommand())
          ..addCommand(FlavorCommand())
          ..addCommand(VersionCommand())
          ..addCommand(ArchitectureCommand())
          ..addCommand(DepsCommand())
          ..addCommand(SecurityCommand())
          ..addCommand(GitCommand())
          ..addCommand(DashboardCommand())
          ..addCommand(ReleaseCommand())
          ..addCommand(FirebaseCommand())
          ..addCommand(DeployCommand());
  }

  late final CommandRunner<int> _runner;

  Future<int> run(List<String> args) async {
    final exitCode = await _runner.run(args);
    return exitCode ?? 0;
  }
}
