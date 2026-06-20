# Makefile Guide

This guide explains how to use the provided Makefile targets for common development, validation, build, and optimization tasks.

## General usage

```bash
make help
make clean
make get
make analyze
make test
make format
```

## Environment run targets

```bash
make local-run
make qa-run
make uat-run
make prod-run
```

## Android and iOS build targets

```bash
make local-apk-release
make qa-appbundle
make prod-ios-release
make prod-build
```

## Optimization targets

```bash
make prod-apk-optimized
make prod-appbundle-optimized
make prod-ios-optimized
make check-size
make analyze-apk
make optimize-assets
```

## Notes

- Use `make help` for the complete command list.
- The `prod-*` optimized targets are intended for release validation and size analysis.
- `check-size` helps verify artifact size and identify oversized outputs.
