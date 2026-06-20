# CLI Architecture

## Command Framework
- Uses `package:args/command_runner.dart` for nested command handling.
- Commands are grouped by domain: `env`, `github`, `flavor`, `version`, `architecture`, `deps`, `security`, `git`, `dashboard`, `release`, `firebase`, and `deploy`.

## Validation
- Required arguments are checked before running the command.
- Environment-specific commands validate inputs and exit with non-zero status when invalid.

## Help System
- `flutter_devops --help` lists all commands.
- `flutter_devops help <command>` is available through the command runner.

## Output Strategy
- Commands print clear success and error messages.
- Generated artifacts are written to the current working directory.
