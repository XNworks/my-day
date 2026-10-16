#!/bin/sh
# Make the data folder writable by the runtime user, then drop privileges.
#
# On Unraid the appdata folder is usually created by root, which a non-root
# container cannot write to. Starting as root and chowning here means "it just
# works" on a fresh install, while the app itself never runs as root.
set -e

DATA_DIR="${DATA_DIR:-/data}"
PUID="${PUID:-1000}"
PGID="${PGID:-1000}"

if [ "$(id -u)" = "0" ]; then
  mkdir -p "$DATA_DIR"
  if ! chown -R "$PUID:$PGID" "$DATA_DIR" 2>/dev/null; then
    echo "warning: could not chown $DATA_DIR to $PUID:$PGID — continuing anyway" >&2
  fi
  exec su-exec "$PUID:$PGID" "$@"
fi

exec "$@"
