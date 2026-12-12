# backup <folder>: compress it into BACKUP_DIR and keep the newest BACKUP_KEEP
backup() {
    [[ -d ${1:-} ]] || die "Usage: toolkit.sh backup <folder>"
    local src name file
    src=$(realpath "$1")
    [[ $src != / ]] || die "Backing up / is not supported"
    [[ $(realpath -m "$BACKUP_DIR")/ != "$src"/* ]] || die "BACKUP_DIR is inside $src"
    name=$(basename "$src")
    file="$BACKUP_DIR/${name}_$(date +%Y%m%d-%H%M%S).tar.gz"

    # backups may hold private files: readable by the owner only
    umask 077
    mkdir -p "$BACKUP_DIR"
    tar -czf "$file" -C "$(dirname "$src")" -- "$name" || { rm -f "$file"; die "Backup failed"; }
    tar -tzf "$file" > /dev/null || die "Backup is damaged: $file"
    info "Saved $file"

    # match the exact timestamp so "web" never removes "web_old" backups
    local stamp='[0-9]{8}-[0-9]{6}\.tar\.gz'
    ls -1 "$BACKUP_DIR" | grep -E "_${stamp}$" | while read -r f; do
        [[ ${f%_*} == "$name" ]] && echo "$f"
    done | sort -r | tail -n +$((BACKUP_KEEP + 1)) | while read -r f; do
        rm -- "$BACKUP_DIR/$f"
        info "Removed old backup $f"
    done
}
