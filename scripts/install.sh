#!/usr/bin/env bash
# Install lct-cooler as a system service running under a dedicated user.
set -euo pipefail
cd "$(dirname "$0")/.."
. scripts/common.sh

require_root

command -v python3 >/dev/null || die "python3 is required"
python3 -c 'import dbus' 2>/dev/null || die "python3-dbus is required (sudo apt install python3-dbus)"
command -v systemctl >/dev/null || die "systemd is required"

if id -u "$SERVICE_USER" >/dev/null 2>&1; then
    info "user $SERVICE_USER already exists"
else
    info "creating system user $SERVICE_USER"
    nologin="$(command -v nologin || echo /usr/sbin/nologin)"
    useradd --system --user-group --no-create-home \
        --home-dir /nonexistent --shell "$nologin" \
        --comment "lct-cooler daemon" "$SERVICE_USER"
fi

info "installing $BIN"
install -Dm755 src/lct-cooler "$BIN"

info "installing D-Bus policy $DBUS_POLICY"
install -Dm644 dbus/lct-cooler.conf "$DBUS_POLICY"
systemctl reload dbus.service 2>/dev/null || true

if [ -e "$CONFIG" ]; then
    info "keeping existing $CONFIG"
else
    info "writing default $CONFIG"
    "$BIN" --print-default-config > "$CONFIG"
    chmod 644 "$CONFIG"
fi

info "installing $UNIT"
install -Dm644 systemd/lct-cooler.service "$UNIT"
systemctl daemon-reload
systemctl enable "$NAME.service"
systemctl restart "$NAME.service"

info "done. status: systemctl status $NAME / logs: sudo journalctl -u $NAME -f"
