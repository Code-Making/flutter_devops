import 'dart:io';

class ArchitectureAuditResult {
  ArchitectureAuditResult({
    required this.score,
    required this.violationCount,
    required this.suggestions,
    required this.scannedFiles,
  });

  final int score;
  final int violationCount;
  final List<String> suggestions;
  final int scannedFiles;

  Map<String, Object> toJson() {
    return {
      'score': score,
      'violationCount': violationCount,
      'suggestions': suggestions,
      'scannedFiles': scannedFiles,
    };
  }
}

class ArchitectureAuditService {
  ArchitectureAuditService(this.projectRoot);

  final String projectRoot;

  ArchitectureAuditResult run() {
    final libDir = Directory('$projectRoot/lib');
    if (!libDir.existsSync()) {
      return ArchitectureAuditResult(
        score: 0,
        violationCount: 1,
        suggestions: const [
          'Add a lib directory to begin architecture analysis.',
        ],
        scannedFiles: 0,
      );
    }

    final files = <File>[];
    _collectDartFiles(libDir, files);

    final suggestions = <String>[];
    var violations = 0;
    var classes = 0;
    var repositories = 0;
    var useCases = 0;

    for (final file in files) {
      final content = file.readAsStringSync();
      if (content.contains('class ') || content.contains('abstract class ')) {
        classes++;
      }
      if (content.contains('Repository') || content.contains('Repo')) {
        repositories++;
      }
      if (content.contains('UseCase') || content.contains('Interactor')) {
        useCases++;
      }
      if (content.contains('void main(') ||
          content.contains('Future<void> main(')) {
        violations++;
      }
    }

    if (classes == 0) {
      suggestions.add(
        'Add domain, data, and presentation layers to improve architecture clarity.',
      );
      violations += 1;
    }
    if (repositories == 0) {
      suggestions.add(
        'Introduce repository abstractions for data access boundaries.',
      );
      violations += 1;
    }
    if (useCases == 0) {
      suggestions.add(
        'Add use case or interactor classes to clarify application flow.',
      );
      violations += 1;
    }

    final score = (100 - violations * 5).clamp(0, 100);

    return ArchitectureAuditResult(
      score: score,
      violationCount: violations,
      suggestions: suggestions,
      scannedFiles: files.length,
    );
  }

  void _collectDartFiles(Directory directory, List<File> result) {
    for (final entity in directory.listSync()) {
      if (entity is File && entity.path.endsWith('.dart')) {
        result.add(entity);
      } else if (entity is Directory) {
        _collectDartFiles(entity, result);
      }
    }
  }
}
