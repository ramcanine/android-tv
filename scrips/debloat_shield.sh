#!/bin/bash

# Connect first: adb connect <shield-ip>

PACKAGES=(
  # === NVIDIA Telemetry / Feedback ===
  "com.nvidia.feedback"
  "com.nvidia.stats"
  "com.nvidia.diagtools"
  "com.nvidia.developerwidget"
  "com.nvidia.tegraprofiler.security"

  # === NVIDIA Features (safe to remove if unused) ===
  "com.nvidia.shield.ask"
  "com.nvidia.shield.nas"
  "com.nvidia.shield.smbauth"
  "com.nvidia.shield.smbserver"
  "com.nvidia.shield.appselector"
  "com.nvidia.shield.nvcustomize"
  "com.nvidia.shield.registration"
  "com.nvidia.shield.welcome"
  "com.nvidia.shield.beta"
  "com.nvidia.shieldbeta"
  "com.nvidia.benchmarkblocker"
  "com.nvidia.nvgamecast"
  "com.nvidia.NvCPLUpdater"
  "com.nvidia.app.messaging"
  "com.nvidia.irtuner"
  "com.nvidia.inputviewer"
  "com.nvidia.osc"
  "com.nvidia.remotelocator"
  "com.nvidia.hotwordsetup"
  "com.nvidia.wifi.countrycode"
  "com.nvidia.tegrazone3"
  "com.nvidia.KeyComboOta"
  "com.nvidia.factory"
  "com.nvidia.factorybundling"
  "com.nvidia.factorysyschecker"
  "com.nvidia.bluetooth.ps3usbpairer"
  "android.autoinstalls.config.nvidia"

  # === Android System Bloat ===
  "com.android.dreams.basic"
  "com.android.gallery3d"
  "com.android.printspooler"
  "com.android.wallpaperbackup"
  "com.android.statementservice"
  "com.android.settings.intelligence"
  "com.android.companiondevicemanager"
  "com.android.htmlviewer"
  "com.android.hotwordenrollment.xgoogle"
  "com.android.hotwordenrollment.okgoogle"
  "com.android.backupconfirm"
  "com.android.mtp"
  "com.android.bluetoothmidiservice"
  "com.android.hotspot2.osulogin"
  "com.android.soundpicker"
  "com.android.pacprocessor"
  "com.android.networkstack.tethering.nvidia"
  "com.android.dynsystem"
  "com.android.sharedstoragebackup"
  "com.android.providers.userdictionary"
  "com.android.providers.contacts"
  "com.android.cts.ctsshim"
  "com.android.cts.priv.ctsshim"

  # === Google Bloat ===
  "com.google.android.backdrop"
  "com.google.android.feedback"
  "com.google.android.marvin.talkback"
  "com.google.android.onetimeinitializer"
  "com.google.android.partnersetup"
  "com.google.android.sss.authbridge"
  "com.google.android.syncadapters.calendar"
  "com.google.android.tungsten.setupwraith"
  "com.google.android.tv.frameworkpackagestubs"
  "com.google.android.tvrecommendations"
  "com.google.android.apps.nbu.smartconnect.tv"
  "com.google.android.katniss"
  "com.google.android.apps.mediashell"
  "com.google.android.tts"
  "com.google.android.tv"

  # === Pre-installed Streaming Apps ===
  "com.amazon.amazonvideo.livingroom.nvidia"
)

echo "Starting debloat — connected devices:"
adb devices
echo ""

for pkg in "${PACKAGES[@]}"; do
  result=$(adb shell pm uninstall -k --user 0 "$pkg" 2>&1)
  if echo "$result" | grep -q "Success"; then
    echo "✅ Removed: $pkg"
  elif echo "$result" | grep -q "not installed"; then
    echo "⏭️  Skipped (not installed): $pkg"
  else
    echo "❌ Failed: $pkg → $result"
  fi
done

echo ""
echo "Done!"
