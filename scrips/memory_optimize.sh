#!/bin/bash

echo "Connecting to NVIDIA Shield TV..."
# Ensure the device is connected over network or USB
adb wait-for-device

echo "Configuring window animation scale..."
adb shell settings put global window_animation_scale 0.5

echo "Configuring transition animation scale..."
adb shell settings put global transition_animation_scale 0.5

echo "Configuring animator duration scale..."
adb shell settings put global animator_duration_scale 0.5

echo "Animation settings successfully updated to 0.5x!"

# Swap IME, THEN remove Gboard
adb shell ime set com.google.android.leanback.ime/com.google.leanback.ime.LeanbackImeService
adb shell pm uninstall -k --user 0 com.google.android.inputmethod.latin

# Cap cached background processes
adb shell settings put global activity_manager_constants "max_cached_processes=4"
