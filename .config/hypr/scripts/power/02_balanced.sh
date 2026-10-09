# ~/.local/bin/power-balanced
#!/bin/bash

# Enable all CPUs
for cpu in /sys/devices/system/cpu/cpu*/online; do
    [ -f "$cpu" ] && echo 1 > "$cpu" 2>/dev/null
done

# Schedutil (balanced)
echo schedutil | tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor > /dev/null

# Moderate GPU
echo 1100 > /sys/class/drm/card0/gt_max_freq_mhz 2>/dev/null

# Moderate laptop mode
echo 2 > /proc/sys/vm/laptop_mode

# WiFi balanced
iw dev wlan0 set power_save on 2>/dev/null

notify-send "Power Profile" "Balanced mode enabled" -t 2000
