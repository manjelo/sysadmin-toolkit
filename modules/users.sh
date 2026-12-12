# users list | users add <name> | users lock <name>
users() {
    case ${1:-} in
        list)
            awk -F: '$3 >= 1000 && $3 < 65534 {print $1}' /etc/passwd ;;
        add|lock)
            [[ -n ${2:-} ]] || die "Usage: toolkit.sh users $1 <name>"
            [[ $2 =~ ^[a-z_][a-z0-9_-]*$ ]] || die "Invalid user name: $2"
            (( EUID == 0 )) || die "Run with sudo"
            if [[ $1 == add ]]; then
                useradd -m -s /bin/bash "$2" && info "Added $2. Set a password: sudo passwd $2"
            else
                [[ $2 != "${SUDO_USER:-}" ]] || die "You cannot lock your own account"
                # expiring the account also blocks SSH key logins
                usermod -L -e 1 "$2" && info "Locked $2"
            fi ;;
        *) die "Usage: toolkit.sh users list|add|lock [name]" ;;
    esac
}
