#!/bin/sh
# Regenerate every printable STL from lapdock.scad (needs OpenSCAD 2021+).
set -e
cd "$(dirname "$0")"
mkdir -p stl
for p in tray_front_left tray_front_right tray_rear_left tray_rear_middle tray_rear_right \
         lid_left lid_right door_left_and_splices door_right; do
  echo "rendering $p"
  openscad -q -D "part=\"$p\"" -o "stl/$p.stl" lapdock.scad
done
