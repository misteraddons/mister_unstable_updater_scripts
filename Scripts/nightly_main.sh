#!/bin/bash
# Installs the newest nightly build of the MiSTer program, or puts the stable one back.
# Based on update_unstable_main.sh by VampierMSX. Use it at your own risk.

ROOT="${MISTER_ROOT:-/media/fat}"
NEW="$ROOT/MiSTer.new"
OLD="$ROOT/.MiSTer.old"
NIGHTLIES="https://api.github.com/repos/MiSTer-unstable-nightlies/Main_MiSTer/releases"
STABLE="https://raw.githubusercontent.com/MiSTer-devel/Distribution_MiSTer/main/MiSTer"
[ -f /etc/ssl/certs/cacert.pem ] && export CURL_CA_BUNDLE=/etc/ssl/certs/cacert.pem

stop() {
    rm -f "$NEW"
    echo
    echo "$1 Nothing was changed."
    sleep 5
    exit 1
}

choice=$(dialog --clear --stdout --title "MiSTer nightly" --menu "Which MiSTer program do you want?" 10 62 2 \
    nightly "Newest nightly build, for testing" \
    stable "Newest stable version") || exit 0
clear

if [ "$choice" = nightly ]; then
    echo "Looking for the newest nightly build..."
    url=$(curl -fsSL "$NIGHTLIES" | jq -r '[.[].assets[] | select(.name | startswith("MiSTer_unstable_"))] | max_by(.created_at) | .browser_download_url')
else
    url="$STABLE"
fi
case "$url" in https://*) ;; *) stop "GitHub did not answer." ;; esac

echo "Downloading ${url##*/}..."
curl -fL --progress-bar -o "$NEW" "$url" || stop "The download failed."

# A complete MiSTer program is larger than 1 MB and starts with the bytes 7f 45 4c 46.
[ "$(wc -c < "$NEW")" -gt 1000000 ] || stop "The download is not complete."
[ "$(head -c 4 "$NEW" | od -An -tx1 | tr -d ' \n')" = 7f454c46 ] || stop "The download is not a MiSTer program."
cmp -s "$NEW" "$ROOT/MiSTer" && stop "You already have this version."

mv "$ROOT/MiSTer" "$OLD" || stop "The current program could not be moved."
if ! mv "$NEW" "$ROOT/MiSTer"; then
    mv "$OLD" "$ROOT/MiSTer"
    stop "The new program could not be installed."
fi
sync
echo "Done. Your MiSTer restarts now."
sleep 3
reboot
