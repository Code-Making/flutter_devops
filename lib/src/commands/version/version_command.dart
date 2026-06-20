import 'dart:io';

import 'package:args/command_runner.dart';

import '../../services/config_service.dart';

class VersionCommand extends Command<int> {
  VersionCommand() {
    addSubcommand(VersionBumpCommand());
  }

  @override
  final name = 'version';

  @override
  final description = 'Manage package versions.';
}

class VersionBumpCommand extends Command<int> {
  @override
  final name = 'bump';

  @override
  final description = 'Bump the package version in pubspec.yaml.';

  @override
  Future<int> run() async {
    final rawLevel = argResults?.rest.isNotEmpty == true
        ? argResults!.rest.first
        : null;
    if (rawLevel == null || !['patch', 'minor', 'major'].contains(rawLevel)) {
      stderr.writeln(
        'Please specify a version bump level: patch, minor, or major.',
      );
      return 64;
    }

    final level = rawLevel;

    final configService = ConfigService(Directory.current.path);
    final currentVersion = configService.getVersion();
    final parts = currentVersion.split('.').map(int.parse).toList();

    late final String nextVersion;
    if (level == 'patch') {
      parts[2] += 1;
      nextVersion = '${parts[0]}.${parts[1]}.${parts[2]}';
    } else if (level == 'minor') {
      parts[1] += 1;
      parts[2] = 0;
      nextVersion = '${parts[0]}.${parts[1]}.${parts[2]}';
    } else {
      parts[0] += 1;
      parts[1] = 0;
      parts[2] = 0;
      nextVersion = '${parts[0]}.${parts[1]}.${parts[2]}';
    }

    configService.updateVersion(nextVersion);
    stdout.writeln('✅ Updated version from $currentVersion to $nextVersion');
    return 0;
  }
}
