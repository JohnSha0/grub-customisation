#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
THEMES_SRC="${SCRIPT_DIR}/themes"
DST="/boot/grub/themes"

THEMES=(
    pjo-trident
    pjo-zeus
    hp-patronus
    ds-squad
    ds-zenitsu
    ds-rui
    sl-jinwoo
    lis-will
    poke-gengar
    poke-pika-bolt
    avengers-ironman
    avengers-snap
    avengers-iron-spider
    spidey-moon
    stitch-stars
    avengers-doom
    avengers-group
    avengers-gold-3d
    avengers-endgame
    wanda-vision
    marvel-moonknight
    coco-marigold
    hackerden-term-v4
    hackerden-term-v3
)

if [[ $EUID -ne 0 ]]; then
    echo "Please run as root: sudo bash $0" >&2
    exit 1
fi

echo "1) Installing ${#THEMES[@]} themes into $DST..."
mkdir -p "$DST"
for t in "${THEMES[@]}"; do
    if [[ ! -d "${THEMES_SRC}/${t}" ]]; then
        echo "  [skip] missing ${THEMES_SRC}/${t}" >&2
        continue
    fi
    rm -rf "${DST}/${t}"
    cp -r "${THEMES_SRC}/${t}" "${DST}/${t}"
done

echo "2) Installing rotation list, CLI, and systemd unit..."
{
    echo "# One theme folder name per line (under /boot/grub/themes/)."
    echo "# Missing entries are skipped automatically."
    printf "%s\n" "${THEMES[@]}"
} > /etc/grub-theme-rotate.list

install -m 755 "${SCRIPT_DIR}/grub-theme-rotate" /usr/local/bin/grub-theme-rotate
install -m 644 "${SCRIPT_DIR}/grub-theme-rotate.service" /etc/systemd/system/grub-theme-rotate.service
mkdir -p /var/lib/grub-theme-rotate
[[ -f /var/lib/grub-theme-rotate/index ]] || echo "0" > /var/lib/grub-theme-rotate/index
# Populate /boot/grub/themes/active as a REAL directory (not a symlink) so update-grub doesn't dereference it
/usr/local/bin/grub-theme-rotate pjo-trident

echo "3) Pointing GRUB_THEME at /boot/grub/themes/active/theme.txt..."
cp /etc/default/grub /etc/default/grub.bak
sed -i 's|^GRUB_THEME=.*|GRUB_THEME="/boot/grub/themes/active/theme.txt"|' /etc/default/grub

echo "4) Enabling rotation service and running update-grub..."
systemctl daemon-reload
systemctl enable grub-theme-rotate.service
update-grub

echo ""
echo "Done! Installed rotation:"
/usr/local/bin/grub-theme-rotate --list
