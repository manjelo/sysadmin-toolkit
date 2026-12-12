#!/usr/bin/env bash
# sysadmin-toolkit: ./toolkit.sh <command>
set -uo pipefail

DIR=$(dirname "$(realpath "$0")")
source "$DIR/lib/common.sh"
source "$DIR/config/toolkit.conf"
for m in "$DIR"/modules/*.sh; do source "$m"; done

cmd=${1:-}
[[ $# -gt 0 ]] && shift

case $cmd in
    monitor|backup|logs|users) "$cmd" "$@" ;;
    *) cat <<USAGE
Usage: ./toolkit.sh <command>
  monitor                 load, memory and disk usage
  backup <folder>         compressed backup
  logs errors             system errors from the last 24 hours
  logs clean [--yes]      delete old log files (preview without --yes)
  users list              normal user accounts
  users add|lock <name>   needs sudo
USAGE
    ;;
esac
