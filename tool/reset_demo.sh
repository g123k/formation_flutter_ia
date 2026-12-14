#!/usr/bin/env bash
# Puts the live demo back to its start, then runs the app on the emulator.
# It erases every change of this folder.
#
#   tool/reset_demo.sh [device]     (emulator-5554 by default)
set -euo pipefail

cd "$(dirname "$0")/.."

readonly device="${1:-emulator-5554}"
readonly app_id='com.example.formation_flutter_ia'
readonly vm_service='.dart_tool/vmservice.txt'

branch="$(git branch --show-current)"
if [[ "$branch" != 'demo' ]]; then
  echo "Refus : ce dossier est sur la branche '$branch', pas sur 'demo'. Revenez-y : git switch demo" >&2
  exit 1
fi

adb="$(command -v adb || echo "${ANDROID_HOME:-$HOME/Library/Android/sdk}/platform-tools/adb")"
if [[ "$("$adb" -s "$device" get-state 2>/dev/null)" != 'device' ]]; then
  echo "Refus : l'appareil '$device' n'est pas connecté." >&2
  exit 1
fi

# The agent may have committed its fix: a plain checkout would keep it.
git reset --hard origin/demo
# Copilot's .mcp.json stays: the agent needs it at the next demo.
git clean -fd -e .mcp.json
rm -f "$vm_service"

# Flocon keeps its last mocks and bad network in the app's data.
if [[ -n "$("$adb" -s "$device" shell pm list packages "$app_id")" ]]; then
  "$adb" -s "$device" shell pm clear "$app_id"
fi

exec flutter run -d "$device" --vmservice-out-file="$vm_service"
