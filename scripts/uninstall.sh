#!/usr/bin/env bash
# Remove everything install.sh added. The settings file is kept unless --purge is given.
set -euo pipefail
cd "$(dirname "$0")/.."
. scripts/common.sh

case "$*" in
    "") purge=no ;;
    --purge) purge=yes ;;
    *) die "usage: sudo $0 [--purge]" ;;
esac

require_root

if [ -e "$UNIT" ]; then
    info "stopping and removing $NAME.service"
    systemctl disable --now "$NAME.service" 2>/dev/null || true
    rm -f "$UNIT"
    systemctl daemon-reload
fi

info "removing $BIN"
rm -f "$BIN"

if [ -e "$DBUS_POLICY" ]; then
    info "removing $DBUS_POLICY"
    rm -f "$DBUS_POLICY"
    systemctl reload dbus.service 2>/dev/null || true
fi

if id -u "$SERVICE_USER" >/dev/null 2>&1; then
    info "removing user $SERVICE_USER"
    userdel "$SERVICE_USER"
    # userdel removes the user's own group on most systems; clean up otherwise
    if getent group "$SERVICE_USER" >/dev/null; then groupdel "$SERVICE_USER"; fi
fi

if [ "$purge" = yes ]; then
    info "removing $CONFIG"
    rm -f "$CONFIG"
elif [ -e "$CONFIG" ]; then
    info "kept $CONFIG (use 'sudo $0 --purge' to remove it)"
fi

info "done"
