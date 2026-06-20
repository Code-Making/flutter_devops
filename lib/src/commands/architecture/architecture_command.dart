import 'dart:convert';
import 'dart:io';

import 'package:args/command_runner.dart';

import '../../services/architecture_audit_service.dart';

class ArchitectureCommand extends Command<int> {
  ArchitectureCommand() {
    addSubcommand(ArchitectureAuditCommand());
  }

  @override
  final name = 'architecture';

  @override
  final description = 'Audit and score architecture quality.';
}

class ArchitectureAuditCommand extends Command<int> {
  @override
  final name = 'audit';

  @override
  final description = 'Analyze architecture quality and produce reports.';

  @override
  Future<int> run() async {
    final projectRoot = Directory.current.path;
    final service = ArchitectureAuditService(projectRoot);
    final result = service.run();

    final jsonPath = '$projectRoot/architecture-report.json';
    final htmlPath = '$projectRoot/architecture-report.html';

    File(jsonPath).writeAsStringSync(
      const JsonEncoder.withIndent('  ').convert(result.toJson()),
    );

    File(htmlPath).writeAsStringSync('''
<!DOCTYPE html>
<html>
<head><meta charset="utf-8"><title>Architecture Report</title></head>
<body>
  <h1>Architecture Audit</h1>
  <p>Score: ${result.score}</p>
  <p>Violation Count: ${result.violationCount}</p>
  <ul>
    ${result.suggestions.map((s) => '<li>$s</li>').join()} 
  </ul>
</body>
</html>
''');

    stdout.writeln('✅ Architecture report generated at $jsonPath');
    stdout.writeln('✅ HTML report generated at $htmlPath');
    return 0;
  }
}
