# ~/.local/bin/power-performance
#!/bin/bash

# Re-enable all CPUs
for cpu in /sys/devices/system/cpu/cpu*/online; do
    [ -f "$cpu" ] && echo 1 > "$cpu" 2>/dev/null
done

# Performance governor
echo performance | tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor > /dev/null

# Max GPU freq
echo 2250 > /sys/class/drm/card0/gt_max_freq_mhz 2>/dev/null

# Disable laptop mode
echo 0 > /proc/sys/vm/laptop_mode

# WiFi performance
iw dev wlan0 set power_save off 2>/dev/null

notify-send "Power Profile" "Performance mode enabled" -t 2000
