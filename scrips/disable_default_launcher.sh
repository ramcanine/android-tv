#!/bin/bash

# Disable stock launcher(s) on NVIDIA Shield TV (or other Android TV devices)
# and let a custom launcher (Projectivy, FLauncher, etc.) take over as default.
#
# Prerequisites:
#   - adb installed on this machine
#   - Shield TV: Settings → Developer Options → Network Debugging ON
#   - Custom launcher already installed on the device
#   - adb connect <shield-ip> established first
#
# Use pm disable-user (not pm uninstall) — this is reversible.
# If something goes wrong, re-enable with:
#   adb shell pm enable <package-name>

STOCK_LAUNCHERS=(
  "com.google.android.tvlauncher"
  "com.google.android.tvrecommendations"
  "com.google.android.leanbacklauncher"
  "com.google.android.leanbacklauncher.recommendations"
)

echo "=== Set Custom Launcher as Default (Shield TV) ==="
echo ""

adb devices | grep -w "device" > /dev/null 2>&1
if [ $? -ne 0 ]; then
  echo "No device connected. Run: adb connect <shield-ip>"
  echo ""
  echo "On the Shield:"
  echo "  Settings → Device Preferences → About → Build (click 7x)"
  echo "  Settings → Developer Options → Network Debugging ON"
  exit 1
fi

echo "Installed launchers on device:"
adb shell pm list packages -3 2>/dev/null || echo "  (none found)"
echo ""

echo "This will disable the stock Android TV launcher(s) above."
echo "Make sure your custom launcher (Projectivy, FLauncher, etc.)"
echo "is already installed before continuing."
echo ""
read -p "Proceed? (y/N): " confirm

if [ "$confirm" != "y" ] && [ "$confirm" != "Y" ]; then
  echo "Cancelled."
  exit 0
fi

DISABLED=0
for pkg in "${STOCK_LAUNCHERS[@]}"; do
  result=$(adb shell pm disable-user --user 0 "$pkg" 2>&1)
  if echo "$result" | grep -qE "disabled-user|already"; then
    echo "  Disabled: $pkg"
    DISABLED=$((DISABLED + 1))
  elif echo "$result" | grep -qE "not installed|Unknown package"; then
    echo "  Skipped (not installed): $pkg"
  else
    echo "  Skipped: $pkg — $result"
  fi
done

echo ""
if [ "$DISABLED" -gt 0 ]; then
  echo "Done. Press the Home button on your remote."
  echo "If prompted, select your custom launcher and choose 'Always'."
else
  echo "No stock launchers were disabled — nothing changed."
fi

echo ""
echo "---"
echo "To restore the stock launcher later:"
echo "  adb shell pm enable com.google.android.tvlauncher"
echo "  adb shell pm enable com.google.android.tvrecommendations"
echo "  adb shell pm enable com.google.android.leanbacklauncher"
echo "  adb shell pm enable com.google.android.leanbacklauncher.recommendations"
