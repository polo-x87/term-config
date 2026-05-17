#!/usr/bin/env bash
# Toolkit 04 — adb logcat: Android device log stream.
# Requires the Android SDK (`adb` on PATH) AND a device connected via USB
# with USB debugging enabled. Without a device, the commands here just print
# their syntax for reference — nothing runs.
set -u

if ! command -v adb >/dev/null; then
  echo "adb not installed. Install Android platform-tools first."
  exit 0
fi

DEVICES=$(adb devices | awk 'NR>1 && $2=="device" {print $1}')

if [ -z "$DEVICES" ]; then
  echo "No device connected. Syntax-only reference below:"
  echo ""
  echo "  adb devices                       # list attached devices"
  echo "  adb logcat                        # stream everything (Ctrl-C to stop)"
  echo "  adb logcat -d                     # dump current buffer and exit"
  echo "  adb logcat -c                     # clear the log buffer"
  echo "  adb logcat *:E                    # only errors"
  echo "  adb logcat ReactNativeJS:V *:S    # only the named tag"
  echo "  adb logcat | grep -i crash        # filter via grep"
  exit 0
fi

echo "--- connected devices ---"
adb devices

echo ""
echo "--- last 20 lines of the log buffer ---"
adb logcat -d -t 20
