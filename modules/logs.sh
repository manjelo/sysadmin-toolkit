# logs errors: recent system errors | logs clean [--yes]: delete old log files
logs() {
    case ${1:-} in
        errors)
            journalctl -p err --since "24 hours ago" --no-pager -n 30 ;;
        clean)
            [[ -d $LOG_DIR ]] || die "No such folder: $LOG_DIR"
            if [[ ${2:-} == --yes ]]; then
                find "$LOG_DIR" -type f -name '*.log' -mtime +"$LOG_DAYS" -print -delete
            else
                find "$LOG_DIR" -type f -name '*.log' -mtime +"$LOG_DAYS" -print
                echo "Preview only. Add --yes to delete the files listed above."
            fi ;;
        *) die "Usage: toolkit.sh logs errors|clean [--yes]" ;;
    esac
}
