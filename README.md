# sysadmin-toolkit

A small Bash toolkit for everyday Linux admin jobs: checking the machine, backing up folders, reading and cleaning logs, and managing user accounts. One entry script, one config file, and a module per job. Built as a team project for our Linux course at Beirut Arab University.

## Commands

```
./toolkit.sh monitor                  load, memory and disk usage, with warnings
./toolkit.sh backup ~/Documents       compressed backup in ~/backups
./toolkit.sh logs errors              system errors from the last 24 hours
./toolkit.sh logs clean               list log files older than 30 days
./toolkit.sh logs clean --yes         delete them
./toolkit.sh users list               normal user accounts
sudo ./toolkit.sh users add sam       create a user
sudo ./toolkit.sh users lock sam      lock a user, SSH keys included
```

## Example

```
$ ./toolkit.sh monitor
Load: 0.42 0.38 0.35 on 8 CPUs
[ok]   Memory 41% used
[ok]   Disk / 63% full
[warn] Disk /home 86% full
```

## Built to be safe

- **Backups are checked and rotated.** Each archive is re-read after it's written, saved readable by the owner only, and only the newest 5 per folder are kept. It refuses to back up `/` or a folder that contains the backup folder.
- **Log cleanup previews first.** `logs clean` only lists files until you add `--yes`.
- **User commands validate input.** Names are checked, `add` and `lock` need sudo, and you can't lock your own account. Locking also expires the account, so SSH key logins stop too.

## Setup

```
git clone https://github.com/manjelo/sysadmin-toolkit.git
cd sysadmin-toolkit
./toolkit.sh
```

Limits, folders and how long things are kept live in `config/toolkit.conf`:

```
DISK_WARN=80      # warn when a disk is this % full
MEM_WARN=80       # warn when memory is this % used
BACKUP_KEEP=5     # backups kept per folder
LOG_DAYS=30       # age of log files that "logs clean" removes
```

## Layout

```
toolkit.sh          entry point: loads the config and modules, routes the command
config/toolkit.conf settings
lib/common.sh       shared output helpers
modules/            monitor.sh, backup.sh, logs.sh, users.sh
```

Needs Bash 4+, coreutils, tar and systemd's journalctl.
