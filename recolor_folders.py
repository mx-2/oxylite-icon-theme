#!/usr/bin/env python3

import argparse
import os
import re

DIRS = [
    "actions", "apps", "categories", "devices", "emblems", "emotes",
    "mimetypes", "places", "preferences", "status", "ui"
]
COLORS = [
    "black", "blue", "brown", "cyan", "green", "grey", "magenta",
    "orange", "red", "violet", "yellow",
]
NUM_GRADIENTS = 4

exclude = re.compile(r'^folder-(?:' + '|'.join(COLORS) + r')\.svg$')

parser = argparse.ArgumentParser(description="Recolor folder icons")
parser.add_argument("color", choices=COLORS, help="Target color")
parser.add_argument(
    "--list", action="store_true", help="List candidate files and exit")
args = parser.parse_args()

with open(f"places/folder-{args.color}.svg", "rb") as f:
    template = f.read().decode("utf-8")

patterns = [""] * NUM_GRADIENTS
replacements = [""] * NUM_GRADIENTS
for i in range(0, NUM_GRADIENTS):
    patterns[i] = re.compile((
            rf'<(?:linear|radial)Gradient\b'
            rf'(?=[^>]*\s+id="folderGradient{i+1})'
            rf'[^>]*>.*?'
            rf'</(?:linear|radial)Gradient>'
        ), re.S)
    replacements[i] = patterns[i].search(template).group()

for d in DIRS:
    for filename in os.listdir(d):
        if not filename.endswith(".svg"):
            continue
        if exclude.match(filename):
            continue

        path = os.path.join(d, filename)
        if os.path.isfile(path) and not os.path.islink(path):
            with open(path, "rb") as f:
                svg = f.read().decode("utf-8")

            recolored = svg
            for i in range(0, NUM_GRADIENTS):
                recolored = patterns[i].sub(replacements[i], recolored)

            if recolored != svg:
                if args.list:
                    print(path)
                else:
                    with open(f"{path}", "wb") as f:
                        f.write(recolored.encode("utf-8"))

if os.path.islink("places/folder.svg"):
    os.remove("places/folder.svg")
    os.symlink(f"folder-{args.color}.svg", "places/folder.svg")
