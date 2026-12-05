#!/bin/bash

DIRS="actions apps categories devices emblems emotes mimetypes places preferences status ui"
thisdir="$(dirname "$(readlink -f "$0")")"
cd "$thisdir" || exit 1

check_svgs() {
    local lic_icons
    local fs_icons
    local unlicensed

    lic_icons="$(yq -r 'to_entries[] | .value | keys[0]' licenses.yml)"
    for icon in $lic_icons; do
        if ! [[ -f "$icon" ]]; then
            echo "$icon does not exist" | tee /dev/stderr
        fi
    done

    # shellcheck disable=SC2086
    fs_icons="$(find $DIRS -type f -name "*.svg")"
    unlicensed=$(comm -23 <(echo "$fs_icons" | sort) <(echo "$lic_icons" | sort))
    for icon in $unlicensed; do
        echo "$icon is unlicensed" | tee /dev/stderr
    done
}

if [[ -n "$(check_svgs "$DIRS")" ]]; then
    exit 1
fi
