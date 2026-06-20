import 'dart:io';

import 'package:yaml/yaml.dart';

class ConfigService {
  ConfigService(this.projectRoot);

  final String projectRoot;

  File get _pubspecFile => File('$projectRoot/pubspec.yaml');

  Map<String, dynamic> loadPubspec() {
    if (!_pubspecFile.existsSync()) {
      throw FileSystemException('pubspec.yaml not found', _pubspecFile.path);
    }

    final content = _pubspecFile.readAsStringSync();
    final yaml = loadYaml(content);

    if (yaml is! YamlMap) {
      throw const FormatException('pubspec.yaml is not a valid mapping');
    }

    return Map<String, dynamic>.from(yaml);
  }

  String getVersion() {
    final config = loadPubspec();
    return (config['version'] as String?) ?? '0.0.0';
  }

  void updateVersion(String newVersion) {
    final lines = _pubspecFile.readAsLinesSync();
    final updated = <String>[];

    var updatedVersion = false;
    for (final line in lines) {
      if (line.trimLeft().startsWith('version:')) {
        updated.add('version: $newVersion');
        updatedVersion = true;
      } else {
        updated.add(line);
      }
    }

    if (!updatedVersion) {
      throw const FormatException('version field not found in pubspec.yaml');
    }

    _pubspecFile.writeAsStringSync('${updated.join('\n')}\n');
  }
}
