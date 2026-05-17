#!/usr/bin/env bash
# Toolkit 07 — jq: query, filter, and transform JSON.
set -u
cd "$(dirname "$0")/.."

JSON=iterm2/DynamicProfiles/Sandbox-Profile.json
[ -f "$JSON" ] || { echo "run iterm2/01-dynamic-profile.sh first"; exit 1; }

if ! command -v jq >/dev/null; then
  echo "jq not installed. brew install jq"
  exit 0
fi

echo "--- pretty-print whole file ---"
jq . "$JSON"

echo ""
echo "--- first profile's name ---"
jq -r '.Profiles[0].Name' "$JSON"

echo ""
echo "--- every key of the first profile ---"
jq -r '.Profiles[0] | keys[]' "$JSON"

echo ""
echo "--- pluck specific fields, rename them ---"
jq '{name: .Profiles[0].Name, guid: .Profiles[0].Guid}' "$JSON"

echo ""
echo "--- generate JSON from scratch (-n = null input) ---"
jq -n --arg name "Generated" '{Profiles: [{Name: $name, Guid: "gen-0001"}]}'
