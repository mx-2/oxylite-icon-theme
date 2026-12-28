#!/bin/bash

DIRS="actions apps categories devices emblems emotes mimetypes places preferences status ui"
thisdir="$(dirname "$(readlink -f "$0")")"
cd "$thisdir" || exit 1

check_symlinks() {
    # shellcheck disable=SC2086
    find $1 -type l -name "*.svg" -print0 | while IFS= read -r -d '' file
    do
        target="$(readlink "$file")"
        # shellcheck disable=SC2001
        prefix="$(echo "$file" | sed 's,/[^/]*$,,')"
        if [[ "$target" == /* ]]; then
            echo "Symlink \"$file\" contains absolute path" | tee /dev/stderr
        elif [[ ! -f "$prefix/$target" ]]; then
            echo "Symlink \"$file\" is broken and points to \"$prefix/$target\"" \
                | tee /dev/stderr
        elif [[ -L "$prefix/$target" ]]; then
            # Exceptions for recoloring
            if [[ "$file" == "places/stock_folder.svg" ]]; then
                continue
            fi
            if [[ "$file" == "mimetypes/inode-directory.svg" ]]; then
                continue
            fi

            echo "Symlink \"$file\" points to other symlink \"$prefix/$target\"" \
                | tee /dev/stderr
        fi
    done
}

if [[ -n "$(check_symlinks "$DIRS")" ]]; then
    exit 1
fi
