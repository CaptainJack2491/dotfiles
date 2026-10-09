# ~/.local/bin/power-extreme
#!/bin/bash

# Disable P-cores and some E-cores (keep 4-6 cores)
for cpu in /sys/devices/system/cpu/cpu{6..11}/online; do
    echo 0 > "$cpu" 2>/dev/null
done

# Powersave governor
echo powersave | tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor > /dev/null

# Cap CPU at 50%
MAX=$(cat /sys/devices/system/cpu/cpu0/cpufreq/cpuinfo_max_freq)
echo $((MAX / 2)) | tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_max_freq > /dev/null

# Minimum GPU
echo 300 > /sys/class/drm/card0/gt_min_freq_mhz 2>/dev/null
echo 300 > /sys/class/drm/card0/gt_max_freq_mhz 2>/dev/null

# Aggressive disk saving
echo 5 > /proc/sys/vm/laptop_mode
echo 1500 > /proc/sys/vm/dirty_writeback_centisecs

# WiFi power save
iw dev wlan0 set power_save on 2>/dev/null

# USB autosuspend
for device in /sys/bus/usb/devices/*/power/autosuspend; do
    echo 1 > "$device" 2>/dev/null
done
for device in /sys/bus/usb/devices/*/power/control; do
    echo auto > "$device" 2>/dev/null
done

# Audio power saving
echo 1 > /sys/module/snd_hda_intel/parameters/power_save 2>/dev/null

# Reduce brightness
echo 20 > /sys/class/backlight/intel_backlight/brightness 2>/dev/null

notify-send "Power Profile" "Extreme power saver enabled" -t 2000
