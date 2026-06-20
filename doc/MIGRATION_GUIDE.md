# Migration Guide

## From the previous manual CLI flow

1. Replace older direct `switch`-based parsing with the new command runner architecture.
2. Use `flutter_devops env create` for environment files.
3. Use `flutter_devops github init` to scaffold workflows.
4. Use `flutter_devops version bump patch|minor|major` for version updates.
5. Run `flutter_devops architecture audit`, `flutter_devops deps audit`, and `flutter_devops security audit` in CI.
