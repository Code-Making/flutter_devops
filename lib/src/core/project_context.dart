import 'dart:io';

class ProjectContext {
  const ProjectContext({required this.projectRoot});

  final String projectRoot;

  static ProjectContext fromCurrentDirectory() {
    return ProjectContext(projectRoot: Directory.current.path);
  }
}
