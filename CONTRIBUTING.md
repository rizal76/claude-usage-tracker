# Contributing

Thanks for taking a look. This is a small Bash project with no build step.

## Requirements

- `bash`, `jq`, `awk`, and a `date` that supports either BSD `-r` or GNU `-d @`
- [`shellcheck`](https://www.shellcheck.net/) for linting (CI runs it)

## Setup

```bash
git clone https://github.com/rizal76/claude-usage-tracker.git
cd claude-usage-tracker
```

To try the status line locally without touching your real config:

```bash
echo '{"rate_limits":{"five_hour":{"used_percentage":29,"resets_at":'$(( $(date +%s) + 3600 ))')}}' \
  | bash scripts/usage-statusline.sh
```

## Before opening a PR

```bash
shellcheck scripts/*.sh tests/*.sh
bash tests/smoke.sh
```

Both must pass. CI runs the same commands on Linux.

## Guidelines

- Keep the status line output to two lines: one for the 5h window, one for the weekly window.
- Do not add runtime dependencies beyond `bash`, `jq`, `awk`, and `date`.
- Add or update a fixture in `tests/fixtures/` and an assertion in `tests/smoke.sh` when behavior changes.
- Update `CHANGELOG.md` under `## [Unreleased]`.
- Do not bump the version in `.claude-plugin/plugin.json`; the maintainer does that at release time.

## Pull requests

- Branch from `main` and open a PR against `main`. Direct pushes to `main` are not accepted.
- Describe the behavior change and paste the relevant test output.

## Reporting bugs

Use the issue template and include your OS, Claude Code version, login type (Pro/Max subscription vs. API), and the output of the status line. Set `USAGE_STATUSLINE_DEBUG=/tmp/usage.log` to capture the JSON Claude Code sends (redact anything sensitive).
