# Shared helpers
info() { echo "[ok]   $*"; }
warn() { echo "[warn] $*"; }
die()  { echo "[error] $*" >&2; exit 1; }
