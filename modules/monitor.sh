# Show load, memory and disk usage
monitor() {
    echo "Load: $(cut -d' ' -f1-3 /proc/loadavg) on $(nproc) CPUs"

    local mem
    mem=$(free | awk '/^Mem:/ {printf "%d", ($2-$7)*100/$2}')
    if (( mem >= MEM_WARN )); then warn "Memory ${mem}% used"; else info "Memory ${mem}% used"; fi

    local use mount
    while read -r use mount; do
        use=${use%\%}
        if (( use >= DISK_WARN )); then warn "Disk $mount ${use}% full"; else info "Disk $mount ${use}% full"; fi
    done < <(df --output=pcent,target -x tmpfs -x devtmpfs -x squashfs -x efivarfs -x overlay | tail -n +2 | grep -v "/\.mount_")   # skip AppImage mounts
}
