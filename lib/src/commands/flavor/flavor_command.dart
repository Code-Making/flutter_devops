import 'dart:io';

import 'package:args/command_runner.dart';

import '../../services/file_service.dart';

class FlavorCommand extends Command<int> {
  FlavorCommand() {
    addSubcommand(FlavorGenerateCommand());
  }

  @override
  final name = 'flavor';

  @override
  final description = 'Generate environment flavor configuration.';
}

class FlavorGenerateCommand extends Command<int> {
  @override
  final name = 'generate';

  @override
  final description = 'Generate Android and iOS flavor setup guidance.';

  @override
  Future<int> run() async {
    final fileService = FileService();
    final guide = '''
# Flavor Setup Guide

## Android
- local
- dev
- qa
- uat
- prod

Use product flavors for each environment and configure unique app IDs and icons.

## iOS
- Create schemes for local/dev/qa/uat/prod.
- Add xcconfig files for build configurations.
- Wire each scheme to the matching config.
''';

    await fileService.ensureDirectory('doc');
    await fileService.writeFile('doc/FLAVOR_SETUP_GUIDE.md', guide);
    stdout.writeln('✅ Generated doc/FLAVOR_SETUP_GUIDE.md');
    return 0;
  }
}
