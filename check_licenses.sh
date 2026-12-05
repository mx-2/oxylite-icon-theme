#!/bin/bash

thisdir="$(dirname "$(readlink -f "$0")")"
cd "$thisdir" || exit 1

check_svgs() {
    grep ^-.\*/.\*: licenses.yml | grep -v \\.svg | tee /dev/stderr
}

if [[ -n "$(check_svgs "$DIRS")" ]]; then
    exit 1
fi
