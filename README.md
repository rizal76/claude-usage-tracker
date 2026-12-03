# claude-usage-tracker

[![release](https://img.shields.io/github/v/release/rizal76/claude-usage-tracker?include_prereleases&sort=semver)](https://github.com/rizal76/claude-usage-tracker/releases)
[![license](https://img.shields.io/github/license/rizal76/claude-usage-tracker)](LICENSE)

A Claude Code status line that shows your plan usage against an even-spread target:

```
◆ CLAUDE USAGE TRACKER  · now Fri 20 Nov 10:02
5h     Usage 29% | Target 41% (2h02m of 5h passed) | 12% under target - OK | Resets today 13:00
Weekly Usage 16% | Target 27% (1d22h of 7d passed) | 11% under target - OK | Resets Wed 25 Nov 12:00
```
(real output from a Claude Code 2.1.329 Max session; when over budget the verdict reads `OVER target by 28% - slow down` in amber/red)

- **Usage**: the plan-limit percentage Claude Code reports.
- **Target**: where usage would be if you spread it evenly over the window (share of the window already passed).
- Green = under target, amber = over, red = more than 10 points over.

## Install

```
/plugin marketplace add rizal76/claude-usage-tracker
/plugin install claude-usage-tracker@claude-usage-tracker
/claude-usage-tracker:setup
```

Or without the plugin system: `git clone` this repo, run `bash scripts/install.sh`, restart Claude Code.
The installer copies the script to `~/.claude/usage-statusline.sh` and sets `statusLine` in `settings.json` (backup kept).

## Uninstall

Restore the backup the installer kept and remove the script:

```bash
mv ~/.claude/settings.json.bak-usage-tracker ~/.claude/settings.json
rm -f ~/.claude/usage-statusline.sh
```

If you use a custom `CLAUDE_CONFIG_DIR`, replace `~/.claude` with it. If you installed through the plugin system, also run `/plugin uninstall claude-usage-tracker@claude-usage-tracker`.

## Tested

- Script run against real Claude Code status line JSON (2.1.329, macOS).
- `/plugin marketplace add` + `/plugin install` from GitHub, installer run from the plugin cache.
- Not tested: the `/claude-usage-tracker:setup` skill invocation itself, Linux/GNU `date`, Windows.

## Limits

- Needs `jq`, `awk`, `date` (macOS or GNU). Not tested on Windows.
- Plan limits are only sent for Claude.ai subscription logins (Pro/Max), after the first reply of a session. Otherwise you see a "no plan-limit data" line.
- A custom `ANTHROPIC_BASE_URL` proxy may strip the rate-limit data.
- The target is a linear pace, not an official cap; Anthropic publishes only the percentage and reset time.
- Debug: set `USAGE_STATUSLINE_DEBUG=/tmp/usage.log` to log the JSON Claude Code sends.

## Changelog

See [CHANGELOG.md](CHANGELOG.md). Releases follow [SemVer](https://semver.org).

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). CI runs `shellcheck` and `bash tests/smoke.sh`.
