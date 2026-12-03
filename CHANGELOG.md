# Changelog

All notable changes to this project are documented here.
The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project uses [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- CI workflow running `shellcheck` and fixture-based smoke tests on pushes to `main` and on pull requests.
- `tests/smoke.sh` and fixtures for under-target, over-target, and no-rate-limit output.
- `CONTRIBUTING.md` and GitHub issue templates.
- Uninstall instructions in the README.

### Fixed

- `install.sh` no longer overwrites its settings backup on a second run, which lost the original `settings.json`.
- Lint-clean no-data guard in `usage-statusline.sh` (no behavior change).

## [0.1.0] - 2026-12-03

### Added

- Claude Code status line showing 5h and weekly plan usage against an even-spread target.
- Green/amber/red pacing verdict with reset time.
- `/claude-usage-tracker:setup` skill and `scripts/install.sh` installer.
- Claude Code plugin marketplace metadata (`marketplace.json`, `plugin.json`).
- MIT license.

[Unreleased]: https://github.com/rizal76/claude-usage-tracker/compare/v0.1.0...HEAD
[0.1.0]: https://github.com/rizal76/claude-usage-tracker/releases/tag/v0.1.0
