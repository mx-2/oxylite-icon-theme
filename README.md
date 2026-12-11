# Oxylite Icons

Oxylite-icons is a icon theme which implements skeuomorphic icons with
modern SVG technology.

It is based on Oxygen, Adwaita and others.
Currently, this icon theme is tested on Gnome and KDE and works best on
HiDPI monitors.

All new icons and icon modifications in this project were created
without the use of AI.

## PNG version

The `oxylite-png` version of this theme uses pre-rendered PNGs for use on
systems that so not support all required SVG features, like KDE Plasma.

## Recoloring Folders

You can recolor the SVG folder icons to match your preference with the script
`recolor_folders.py`. This modification is applied in-place of you copy of
this theme and can switch back and forth.

If you use the PNG variant, you have to recolor the SVGs first and then
re-render the PNG images. To do so, run the script `render_pngs.sh`.
This script requires the `rsvg-convert` utility and will create an `oxylite-png`
subdirectory based on the currently selected color of the SVG theme.

Note: The released PNG archive is static and cannot be recolored.

## License

The whole icon theme is license under the GPLv3.
Individual icons may have a different compatible license, see `licenses.yml`
for details. Referenced licenses in this file are in SPDX format.
See https://spdx.org/licenses/ for the full license texts.

This icon theme is a standalone project not affiliated with any of the
applications shown in some icons. All trademarks belong to their
respective owners.
