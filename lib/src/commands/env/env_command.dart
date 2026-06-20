import 'dart:io';

import 'package:args/command_runner.dart';

import '../../services/file_service.dart';

class EnvCommand extends Command<int> {
  EnvCommand() {
    addSubcommand(EnvCreateCommand());
  }

  @override
  final name = 'env';

  @override
  final description = 'Create environment configuration files.';
}

class EnvCreateCommand extends Command<int> {
  @override
  final name = 'create';

  @override
  final description =
      'Create .env.local, .env.qa, .env.uat, and .env.prod files.';

  @override
  Future<int> run() async {
    final fileService = FileService();
    final environments = <String, String>{
      '.env.local': 'API_URL=\nAPP_NAME=Local\n',
      '.env.qa': 'API_URL=\nAPP_NAME=QA\n',
      '.env.uat': 'API_URL=\nAPP_NAME=UAT\n',
      '.env.prod': 'API_URL=\nAPP_NAME=Prod\n',
    };

    for (final entry in environments.entries) {
      final file = File(entry.key);
      if (file.existsSync()) {
        stdout.writeln('⚠️  ${entry.key} already exists');
      } else {
        await fileService.writeFile(entry.key, entry.value);
        stdout.writeln('✅ Created ${entry.key}');
      }
    }

    stdout.writeln();
    stdout.writeln('🎉 Environment files generated successfully');
    return 0;
  }
}
