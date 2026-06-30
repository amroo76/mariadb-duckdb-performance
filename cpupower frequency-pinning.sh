cpupower frequency-set -d 2750MHz >/dev/null 2>&1
cpupower frequency-set -u 2750MHz >/dev/null 2>&1
cpupower frequency-set -g performance >/dev/null 2>&1
echo -1 > /proc/sys/kernel/perf_event_paranoid
echo 0 > /proc/sys/kernel/yama/ptrace_scope
sudo sh -c " echo 0 > /proc/sys/kernel/kptr_restrict"
echo 1 > /proc/sys/kernel/sysrq
echo x > /proc/sysrq-trigger
echo '0' > /sys/devices/system/cpu/cpufreq/boost

cpupower frequency-set -g userspace
cpupower frequency-set -f 2750MHz
# Set governor to performance across all cores
echo "performance" | tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor

# Hard-lock the minimum allowable speed to Pstate-P0
echo "2750000" | tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_min_freq

# Hard-lock the maximum allowable speed to Pstate-P0
echo "2750000" | tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_max_freq

cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_cur_freq

watch -n 1 "grep -E '^cpu MHz' /proc/cpuinfo"

