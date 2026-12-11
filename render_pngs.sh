#!/bin/bash

DIRS="actions apps categories devices emblems emotes mimetypes places preferences status ui"
thisdir="$(dirname "$(readlink -f "$0")")"
cd "$thisdir" || exit 1

mkdir -p oxylite-png
for d in $DIRS; do
    mkdir -p "oxylite-png/$d"
    for svg in "$d/"*.svg; do
        if ! [[ -e $svg ]]; then
            continue
        fi

        png="oxylite-png/${svg/.svg/.png}"
        if [[ -L $svg ]]; then
            target=$(readlink "$svg" | sed 's/\.svg$/.png/')
            if ! [[ -L $png && $(readlink "$png") == "$target" ]]; then
                rm -f "$png"
                ln -sf "$target" "$png"
            fi
        elif [[ -f $svg ]]; then
            if ! [[ -f $png && ! -L $png && $png -nt $svg ]]; then
                rm -f "$png"
                rsvg-convert --output="$png" "$svg"
            fi
        fi
    done
done

cp index.theme licenses.yml README.md oxylite-png/
sed -i 's/Name=Oxylite icons/Name=Oxylite PNG icons/' oxylite-png/index.theme
