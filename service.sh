#!/system/bin/sh

# --- fungsi cek path LPM ---
get_lpm_path() {
    for path in \
        /sys/module/lpm_levels/parameters/sleep_disabled \
        /sys/module/msm_pm/modes/cpu0/cpu0_slp_residency_disabled \
        /sys/module/lpm_levels/lpm_sleep_disabled
    do
        if [ -w "$path" ]; then
            echo "$path"
            return
        fi
    done
    echo ""
}

LPM_PATH=$(get_lpm_path)
[ -z "$LPM_PATH" ] && echo "⚠️ Tidak ditemukan path LPM, deep sleep mungkin tidak efektif"

# --- keyword screen ON/OFF fallback ---
KEYWORD_ON="power:screen_on"
KEYWORD_OFF="power:screen_off"

# Beberapa ROM/Kernel bisa beda
[ -z "$(cat /dev/kmsg | grep -m1 'power:screen_on')" ] && KEYWORD_ON="state=ON"
[ -z "$(cat /dev/kmsg | grep -m1 'power:screen_off')" ] && KEYWORD_OFF="state=OFF"

# --- listener event ---
(
    cat /dev/kmsg | grep --line-buffered -E "$KEYWORD_ON|$KEYWORD_OFF" | while read -r line; do
        if echo "$line" | grep -q "$KEYWORD_ON"; then
            [ -n "$LPM_PATH" ] && echo 0 > "$LPM_PATH" 2>/dev/null
            echo "💡 Screen ON detected, CPU normal"
        fi
        if echo "$line" | grep -q "$KEYWORD_OFF"; then
            [ -n "$LPM_PATH" ] && echo 1 > "$LPM_PATH" 2>/dev/null
            echo mem > /sys/power/state 2>/dev/null
            echo "💤 Screen OFF detected, forcing deep sleep"
        fi
    done
) &
