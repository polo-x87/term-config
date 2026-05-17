#!/usr/bin/env bash
# Lesson 01 — write an iTerm2 Dynamic Profile JSON via heredoc.
# Real path: ~/Library/Application Support/iTerm2/DynamicProfiles/
# Sandbox path: lessons/iterm2/DynamicProfiles/
# iTerm watches that real dir and picks up new profiles automatically.
set -euo pipefail
cd "$(dirname "$0")"
TARGET=DynamicProfiles/Sandbox-Profile.json

cat <<'EOF' > "$TARGET"
{
  "Profiles": [
    {
      "Name": "Sandbox",
      "Guid": "sandbox-profile-0001",
      "Normal Font": "MesloLGS-Regular 13",
      "Background Color": { "Red Component": 0.05, "Green Component": 0.07, "Blue Component": 0.09 },
      "Foreground Color": { "Red Component": 0.92, "Green Component": 0.92, "Blue Component": 0.92 },
      "Cursor Color":     { "Red Component": 0.00, "Green Component": 0.83, "Blue Component": 0.67 },
      "Working Directory": "/Users/user/vault/_term-config",
      "Custom Directory": "Yes"
    }
  ]
}
EOF

echo "--- profile written ---"
cat "$TARGET"
echo ""
echo "To install for real: cp '$TARGET' \"\$HOME/Library/Application Support/iTerm2/DynamicProfiles/\""
