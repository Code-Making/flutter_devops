import 'dart:io';

import 'package:args/command_runner.dart';

class DeployCommand extends Command<int> {
  DeployCommand() {
    addSubcommand(DeployFirebaseCommand());
  }

  @override
  final name = 'deploy';

  @override
  final description = 'Deploy artifacts to configured targets.';
}

class DeployFirebaseCommand extends Command<int> {
  DeployFirebaseCommand() {
    argParser.addOption(
      'environment',
      abbr: 'e',
      allowed: ['dev', 'qa', 'uat', 'prod'],
      help: 'Firebase environment to deploy to.',
    );
  }

  @override
  final name = 'firebase';

  @override
  final description = 'Deploy to Firebase App Distribution.';

  @override
  Future<int> run() async {
    final environment = argResults?['environment'] as String?;
    if (environment == null) {
      stderr.writeln('Please specify an environment: dev, qa, uat, or prod.');
      return 64;
    }

    stdout.writeln('✅ Deployment to Firebase $environment started.');
    return 0;
  }
}
