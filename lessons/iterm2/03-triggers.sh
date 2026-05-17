#!/usr/bin/env bash
# Lesson 03 — write an iTerm2 Dynamic Profile that includes Triggers.
# Triggers watch terminal output and react: highlight, bounce dock, run script, etc.
set -euo pipefail
cd "$(dirname "$0")"
TARGET=DynamicProfiles/Triggers-Profile.json

cat <<'EOF' > "$TARGET"
{
  "Profiles": [
    {
      "Name": "With Triggers",
      "Guid": "triggers-profile-0001",
      "Triggers": [
        {
          "regex": "(?i)error|fail|fatal",
          "action": "HighlightTrigger",
          "parameter": "{\"text-color\":{\"Red Component\":1,\"Green Component\":0.42,\"Blue Component\":0.42},\"background-color\":{\"Red Component\":0,\"Green Component\":0,\"Blue Component\":0}}",
          "partial": true
        },
        {
          "regex": "Build succeeded",
          "action": "BounceTrigger",
          "partial": true
        },
        {
          "regex": "Password:",
          "action": "AlertTrigger",
          "parameter": "Password prompt detected",
          "partial": true
        }
      ]
    }
  ]
}
EOF

echo "--- $TARGET ---"
cat "$TARGET"
echo ""
echo "Install for real:"
echo "  cp '$TARGET' \"\$HOME/Library/Application Support/iTerm2/DynamicProfiles/\""
