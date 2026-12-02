#!/usr/bin/env bash
# Re-apply the Aerospace app -> workspace mapping to already-open windows.
#
# `on-window-detected` rules in aerospace.toml only fire for new windows.
# Keep the table below in sync with those rules.
#
#   1 Google Chrome            A Mimestream
#   2 Rex                      B Slack / Teams / Discord / Zoom / Webex
#   3 Zed                      C Linear
#   4 Claude                   D Reflect
#   5 Codex                    E YouTube (Chrome PWA)
#   6 Amp                      F 1Password
#   7 VS Code
#   8, 9 free
#
# Monitor placement is handled by workspace-to-monitor-force-assignment.
#
# Bound to alt-shift-r in aerospace.toml.

set -euo pipefail

PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

if ! command -v aerospace >/dev/null 2>&1; then
    echo "aerospace CLI not found in PATH" >&2
    exit 1
fi

# Matched case-insensitively against "<bundle-id> <app-name>" (regex).
# Format: workspace|pattern
MAPPING=(
    '1|com\.google\.Chrome '
    '2|com\.superlogical\.rex '
    '3|dev\.zed\.Zed '
    '4|com\.anthropic\.claudefordesktop '
    '5|com\.openai\.codex '
    '6|com\.ampcode\.amp\.macos '
    '7|com\.microsoft\.VSCode '
    'A|com\.mimestream\.Mimestream '
    'B|com\.tinyspeck\.slackmacgap |com\.microsoft\.teams2 |com\.hnc\.Discord |us\.zoom\.xos |Cisco-Systems\.Spark '
    'C|com\.linear '
    'D|app\.reflect\.desktop '
    'E|^[^ ]+ YouTube$'
    'F|com\.1password\.1password '
)

windows=$(aerospace list-windows --all --format '%{window-id} %{app-bundle-id} %{app-name}')

for entry in "${MAPPING[@]}"; do
    ws="${entry%%|*}"
    pattern="${entry#*|}"
    # Drop the window id column before matching, then re-attach it for the move.
    ids=$(printf '%s\n' "$windows" \
          | awk -v pat="$pattern" '{ id=$1; $1=""; sub(/^ /, ""); if (tolower($0) ~ tolower(pat)) print id }')
    for id in $ids; do
        aerospace move-node-to-workspace --window-id "$id" "$ws" >/dev/null 2>&1 || true
    done
done

# Refresh sketchybar (workspace indicators)
if command -v sketchybar >/dev/null 2>&1; then
    sketchybar --trigger aerospace_workspace_change \
        FOCUSED_WORKSPACE="$(aerospace list-workspaces --focused)" >/dev/null 2>&1 || true
fi

echo "Relayout: done"
