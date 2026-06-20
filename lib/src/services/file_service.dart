import 'dart:io';

class FileService {
  const FileService();

  Future<void> ensureDirectory(String path) async {
    final directory = Directory(path);
    if (!directory.existsSync()) {
      await directory.create(recursive: true);
    }
  }

  Future<void> writeFile(String path, String contents) async {
    final file = File(path);
    await ensureDirectory(file.parent.path);
    await file.writeAsString(contents);
  }

  bool exists(String path) => File(path).existsSync();

  String read(String path) => File(path).readAsStringSync();

  List<FileSystemEntity> listChildren(String path) {
    final directory = Directory(path);
    if (!directory.existsSync()) {
      return const [];
    }
    return directory.listSync();
  }
}
