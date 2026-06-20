import 'dart:io';

import 'package:args/command_runner.dart';

import '../../services/file_service.dart';

class GithubCommand extends Command<int> {
  GithubCommand() {
    addSubcommand(GithubInitCommand());
  }

  @override
  final name = 'github';

  @override
  final description = 'Generate GitHub Actions and repository templates.';
}

class GithubInitCommand extends Command<int> {
  @override
  final name = 'init';

  @override
  final description = 'Generate CI/CD workflows for Flutter projects.';

  @override
  Future<int> run() async {
    final fileService = FileService();
    await fileService.ensureDirectory('.github/workflows');

    final workflows = {
      '.github/workflows/flutter-ci.yml': _ciWorkflow,
      '.github/workflows/flutter-pr.yml': _prWorkflow,
      '.github/workflows/flutter-release.yml': _releaseWorkflow,
      '.github/workflows/flutter-qa.yml': _qaWorkflow,
      '.github/workflows/flutter-prod.yml': _prodWorkflow,
      '.github/workflows/security.yml': _securityWorkflow,
      '.github/workflows/dependency-audit.yml': _dependencyAuditWorkflow,
    };

    for (final entry in workflows.entries) {
      await fileService.writeFile(entry.key, entry.value);
      stdout.writeln('✅ Generated ${entry.key}');
    }

    return 0;
  }

  String get _ciWorkflow => '''
name: Flutter CI

on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.24.0'
      - run: flutter pub get
      - run: flutter analyze
      - run: flutter test
''';

  String get _prWorkflow => '''
name: Flutter PR Validation

on:
  pull_request:

jobs:
  validate:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.24.0'
      - run: flutter pub get
      - run: flutter analyze
      - run: flutter test
      - run: dart run flutter_devops architecture audit
      - run: dart run flutter_devops security audit
      - run: dart run flutter_devops deps audit
''';

  String get _releaseWorkflow => '''
name: Flutter Release

on:
  workflow_dispatch:
    inputs:
      environment:
        description: Environment to deploy
        required: true
        default: prod

jobs:
  release:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.24.0'
      - run: flutter pub get
      - run: flutter analyze
      - run: flutter test
      - run: flutter build apk --release
      - run: flutter build appbundle --release
      - run: flutter build ios --release --no-codesign
''';

  String get _qaWorkflow => '''
name: Flutter QA

on:
  push:
    branches: [qa]

jobs:
  qa:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.24.0'
      - run: flutter pub get
      - run: flutter analyze
      - run: flutter test
''';

  String get _prodWorkflow => '''
name: Flutter Prod

on:
  push:
    branches: [prod]

jobs:
  prod:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.24.0'
      - run: flutter pub get
      - run: flutter analyze
      - run: flutter test
''';

  String get _securityWorkflow => '''
name: Security Audit

on:
  schedule:
    - cron: '0 3 * * 1'
  workflow_dispatch:

jobs:
  security:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: dart run flutter_devops security audit
''';

  String get _dependencyAuditWorkflow => '''
name: Dependency Audit

on:
  schedule:
    - cron: '0 2 * * 1'
  workflow_dispatch:

jobs:
  deps:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: dart run flutter_devops deps audit
''';
}
