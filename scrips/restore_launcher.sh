#!/bin/bash

# Re-enable stock launcher(s) on NVIDIA Shield TV (or other Android TV devices)
# and undo what set_launcher.sh did.
#
# Prerequisites:
#   - adb installed on this machine
#   - adb connect <shield-ip> established

STOCK_LAUNCHERS=(
  "com.google.android.tvlauncher"
  "com.google.android.tvrecommendations"
  "com.google.android.leanbacklauncher"
  "com.google.android.leanbacklauncher.recommendations"
)

echo "=== Restore Stock Launcher (Shield TV) ==="
echo ""

adb devices | grep -w "device" > /dev/null 2>&1
if [ $? -ne 0 ]; then
  echo "No device connected. Run: adb connect <shield-ip>"
  exit 1
fi

echo "This will re-enable the stock Android TV launcher(s)."
read -p "Proceed? (y/N): " confirm

if [ "$confirm" != "y" ] && [ "$confirm" != "Y" ]; then
  echo "Cancelled."
  exit 0
fi

ENABLED=0
for pkg in "${STOCK_LAUNCHERS[@]}"; do
  result=$(adb shell pm enable --user 0 "$pkg" 2>&1)
  if echo "$result" | grep -qE "enabled|already"; then
    echo "  Enabled: $pkg"
    ENABLED=$((ENABLED + 1))
  elif echo "$result" | grep -qE "not installed|Unknown package"; then
    echo "  Skipped (not installed): $pkg"
  else
    echo "  Skipped: $pkg — $result"
  fi
done

echo ""
if [ "$ENABLED" -gt 0 ]; then
  echo "Done. Press the Home button on your remote — the stock launcher should now appear."
else
  echo "No stock launchers were enabled — nothing changed."
fi
