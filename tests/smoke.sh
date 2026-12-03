#!/usr/bin/env bash
# Smoke tests for scripts/usage-statusline.sh against committed fixtures.
# Resets are pinned relative to "now" so the expected targets stay stable.
set -euo pipefail

root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
script="$root/scripts/usage-statusline.sh"
fixtures="$root/tests/fixtures"
now=$(date +%s)
status=0

render() { # fixture
  jq --argjson now "$now" '
    .rate_limits.five_hour.resets_at = $now + 3600 |
    .rate_limits.seven_day.resets_at = $now + 172800
  ' "$fixtures/$1" | "$script"
}

check() { # name needle haystack
  if [[ "$3" == *"$2"* ]]; then
    printf 'ok   %s\n' "$1"
  else
    printf 'FAIL %s\n     missing: %s\n     got: %s\n' "$1" "$2" "$3"
    status=1
  fi
}

under=$(render under-target.json)
check "under: header" "CLAUDE USAGE TRACKER" "$under"
check "under: 5h target" "Target 80%" "$under"
check "under: 5h verdict" "51% under target - OK" "$under"
check "under: weekly target" "Target 71%" "$under"
check "under: weekly verdict" "55% under target - OK" "$under"

over=$(render over-target.json)
check "over: 5h verdict" "OVER target by 10% - slow down" "$over"

empty=$(jq -c . "$fixtures/no-rate-limits.json" | "$script")
check "no data: message" "no plan-limit data yet" "$empty"

# Installer: a re-run must keep the original settings as the backup.
cfg=$(mktemp -d)
echo '{"theme":"dark"}' > "$cfg/settings.json"
CLAUDE_CONFIG_DIR="$cfg" bash "$root/scripts/install.sh" >/dev/null
CLAUDE_CONFIG_DIR="$cfg" bash "$root/scripts/install.sh" >/dev/null
check "install: statusLine set" "usage-statusline.sh" "$(jq -r .statusLine.command "$cfg/settings.json")"
check "install: keeps theme" "dark" "$(jq -r .theme "$cfg/settings.json")"
check "install: backup is original" "null" "$(jq -r .statusLine "$cfg/settings.json.bak-usage-tracker")"
rm -rf "$cfg"

exit "$status"
