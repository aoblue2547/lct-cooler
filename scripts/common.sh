# Shared settings for install.sh / uninstall.sh.
NAME=lct-cooler
SERVICE_USER=lct-cooler
BIN=/usr/local/bin/$NAME
CONFIG=/etc/$NAME.conf
UNIT=/etc/systemd/system/$NAME.service
DBUS_POLICY=/etc/dbus-1/system.d/$NAME.conf

info() { printf '==> %s\n' "$*"; }
die() { printf 'error: %s\n' "$*" >&2; exit 1; }

require_root() {
    [ "$(id -u)" -eq 0 ] || die "run as root (sudo $0)"
}
