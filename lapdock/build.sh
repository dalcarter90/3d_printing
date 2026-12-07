#!/bin/sh
# Regenerate every printable STL from lapdock.scad (needs OpenSCAD 2021+).
set -e
cd "$(dirname "$0")"
mkdir -p stl
for p in tray_front_left tray_front_right tray_rear_left tray_rear_right \
         tray_left tray_right lid_left lid_right small_parts; do
  echo "rendering $p"
  openscad -q -D "part=\"$p\"" -o "stl/$p.stl" lapdock.scad
done
