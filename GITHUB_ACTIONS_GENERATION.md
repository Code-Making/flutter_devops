# GitHub Actions Generation Guide

## Generated Workflow Set
- `.github/workflows/flutter-ci.yml`
- `.github/workflows/flutter-pr.yml`
- `.github/workflows/flutter-release.yml`
- `.github/workflows/flutter-qa.yml`
- `.github/workflows/flutter-prod.yml`
- `.github/workflows/security.yml`
- `.github/workflows/dependency-audit.yml`

## Workflow Responsibilities
- CI runs `flutter pub get`, `flutter analyze`, and `flutter test`.
- PR validation adds architecture, security, and dependency checks.
- Release workflows handle build and deployment preparation.
