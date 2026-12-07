# Legion Go 2 Lapdock

A 3D-printed laptop shell that turns the Legion Go 2 into a laptop:

- **Lid:** an UPERFECT GR14BU 14" 3K OLED touch monitor.
- **Base:** a Lenovo Multi-Device Wireless Keyboard (KB331U) and your UGREEN Revodok Pro hub.
- **Connection:** the Go 2 plugs into the hub with one USB-C cable.
- **Hub access:** the hub sits under two palm-rest panels held on by magnets. Lift them
  off, unplug, and the hub comes out, with no screws or tools.

![Lapdock open](images/lapdock_open.png)
![Back: port windows and cable slots on the right](images/lapdock_back.png)
![Base with the palm-rest panels off: hub bay in front, keyboard behind](images/base_tray.png)

> **Status: v2. Designed and checked in software, but not yet built.** Every part size
> is a parameter at the top of `lapdock.scad`. **The hub size is a placeholder
> (165 × 70 × 20 mm).** Measure your parts, update the numbers, and run `./build.sh`
> before printing. If a part doesn't fit, OpenSCAD stops with a message saying which one.

## Parts

| Part | Notes |
|---|---|
| UPERFECT GR14BU 14" OLED monitor | Spec size 310 × 216 × 7 mm, with the kickstand folded. Its ports are on the right edge and its buttons on the left. |
| Lenovo Multi-Device Wireless Keyboard (KB331U) | Spec size 255.8 × 106 × 5.6 mm. Take off the rubber tilt stand so it sits flat. It's wireless, so it needs no cable. |
| UGREEN Revodok Pro hub | Sits in the palm-rest bay. The bay fits up to about 270 × 73 mm, and the base height follows `hub_h`. |
| Charger | USB-C PD, 100 W, ideally with 2 ports (see Wiring). |
| Cables | Short USB-C to USB-C (monitor touch and power), and short HDMI to mini-HDMI (video). Right-angle plugs help. |

Hardware:

| Qty | Part | Where |
|---|---|---|
| 12 | M3 × 20 socket-head bolts + M3 nuts | the tray's left/right seams (4 front, 8 under the keyboard) |
| 4 | M3 × 16 socket-head bolts + M3 nuts | the front/back seam, one per keyboard channel |
| 4 | M3 × 16 screws | the front/back seam at the side walls (they thread into the plastic) |
| 12 | M3 × 8 flat-head (countersunk) + M3 nuts | lid seam splice plates |
| 2 | M4 × 30 bolts, 2 nylon-lock nuts, 4 washers (+ spring/wave washers) | hinges |
| 16 | 6 × 2 mm disc magnets | palm-rest panels (8 in the panels, 8 in the base posts) |
| — | 1 mm felt pads, rubber feet | base rim corners (so the screen never touches the keys), underside |
| — | CA glue or 2-part epoxy | tray seams and magnets |

## Wiring

One cable from the Go 2 (option B):

```
Legion Go 2 ── USB-C ──► hub (palm-rest bay)
                          ├─ HDMI ───► monitor mini-HDMI    (video, up to 4K 60 Hz)
                          ├─ USB-C ──► monitor USB-C        (touch, and power if the hub port can)
                          ├─ USB-A ◄── keyboard receiver    (or use Bluetooth)
                          └─ PD in ◄── charger, 100 W
```

- The Go 2 cable and the charger come in through the slot in the right wall, beside the hub.
- The monitor cables leave the lid through its right-side port windows. They enter the
  base through the slot at the back of the right wall, then run along the covered
  tunnel beside the keyboard and through the divider into the hub bay.
- **Monitor power.** The OLED can draw more than a hub's USB-C data port supplies at
  full brightness. If it flickers or dims, power it from the charger's second port
  instead, using its other USB-C input.
- **For 120 Hz,** plug the monitor straight into the Go 2's second USB-C port instead
  of the hub (option A). You lose the single-cable setup, but get full refresh rate
  and touch over one cable.

## Printing (Arapahoe Libraries Prusa MK3S+)

The library's rules are 250 × 210 mm, under 5 hours, standard settings, and one request
at a time. Every file is exported in its print orientation and fits the bed as-is.

The base is five pieces:

- The palm-rest half splits left/right at the centre.
- The keyboard half splits into three.
- The seams are staggered like bricks, which makes the joined tray stiffer.

Times are PrusaSlicer 2.7 estimates for the MK3S+ (0.20 mm QUALITY, PLA, default
2 walls / 15 % infill, no supports):

| # | File | Size (mm) | Time | Filament |
|---|---|---|---|---|
| 1 | `stl/tray_front_left.stl` | 158 × 109 × 26 | 4 h 18 m | 46 g |
| 2 | `stl/tray_front_right.stl` | 158 × 109 × 26 | 4 h 08 m | 43 g |
| 3 | `stl/tray_rear_left.stl` | 95 × 127 × 39 | 4 h 33 m | 53 g |
| 4 | `stl/tray_rear_middle.stl` | 126 × 113 × 26 | 3 h 59 m | 43 g |
| 5 | `stl/tray_rear_right.stl` | 95 × 127 × 39 | 4 h 25 m | 51 g |
| 6 | `stl/lid_left.stl` | 228 × 158 × 12 | 3 h 30 m | 43 g |
| 7 | `stl/lid_right.stl` | 228 × 158 × 12 | 3 h 29 m | 42 g |
| 8 | `stl/door_left_and_splices.stl` (left panel + 3 lid splice plates) | 208 × 106 × 4 | 3 h 12 m | 42 g |
| 9 | `stl/door_right.stl` | 155 × 106 × 2 | 2 h 32 m | 37 g |

That's about 34 hours and 400 g in total.

Changing the hub size (`hub_h` especially) changes the base height and therefore these
times. Re-slice before you submit.

## Assembly

1. **Tray.**
   - Glue and bolt the three rear pieces together. Use M3 × 20 bolts through the
     blocks under the keyboard, reaching in from the open channels.
   - Join the two front pieces the same way, reaching in from the open hub bay.
   - Join front to rear. Put M3 × 16 bolts through the divider, with heads in the hub
     bay and nuts in the keyboard channels. At each side wall, an M3 × 16 screw threads
     into the rear piece.
2. **Magnets.** Glue a magnet into each of the 8 posts in the hub bay and each of the
   8 pockets under the panels. Check the polarity first, so each pair attracts.
3. **Hub.** Set the hub between the four corner stops.
   - Plug in the HDMI, the monitor USB-C, the keyboard receiver and the charger.
   - Run the Go 2 cable out of the right-wall slot.
4. **Keyboard.** Drop it into the pocket behind the hub bay.
5. **Lid.**
   - Slide the monitor into one lid half from the open seam side, screen facing the
     front lip.
   - Slide the other half on.
   - Join the halves with the three splice plates on the back: flat-head screws from
     inside the monitor pocket, with nuts in the plate's hex pockets.
6. **Hinge.**
   - Line up the knuckles and push an M4 × 30 bolt through each hinge.
   - Fit washers and a nyloc nut. Spring or wave washers keep the friction steady.
   - Tighten until the lid holds its angle.
7. **Panels and pads.**
   - Drop the palm-rest panels on. Lift them off later with the finger scoop at the
     front.
   - Put felt pads on the base rim's corners and rubber feet underneath.

## Checks run on this design

- Every piece fits a 250 × 210 mm bed, is a single watertight body, and slices in
  under 4 h 35 m.
- **Hinge sweep:** the lid was rotated against the base. It's collision-free from
  closed to 135°.
- **Lid stop:** at 135° the lid rests on a printed tooth behind each base knuckle.
- **Tipping:** I estimated the GR14BU at 590 g, the keyboard at about 300 g and the hub
  at about 150 g.
  - With those weights, the base would tip backward past about 150°.
  - The stop keeps the lid at 135°, short of that.
  - A lighter hub makes the base easier to tip, so leave the stop in.
- **Clearances:**
  - 0.6 mm around the monitor, keyboard and hub.
  - Keys sit 1.5 mm below the rim.
  - The screen clears the keys by about 4 mm when closed.
  - The bay leaves 22 mm behind the hub for its plugs.

## Known limits / to verify

- **Measure the hub.** Set `hub_l`, `hub_w` and `hub_h` to your hub. Also check which
  sides its ports are on.
  - The bay leaves 22 mm behind the hub, and room to the left and right.
  - Plugs that stick out of the hub's front need `hub_front` raised.
- **Measure the monitor.** Set `mon_w`, `mon_h` and `mon_t` to your GR14BU.
  - Set `port_windows_right` (ports) and `port_windows_left` (buttons) too, measured
    from the monitor's top edge.
  - The right windows are open toward the back of the lid, so plugs thicker than the
    monitor still fit.
- **Keyboard thickness.** The KB331U's 5.6 mm is from its spec sheet, without the
  rubber stand. Check yours with calipers.
- The hinge is printed PLA with friction from the bolt. It may loosen over time, so
  re-tighten the nut or add spring washers.
- The library prints in PLA. PETG would be tougher, especially for the hinge knuckles,
  the stop teeth, and the base in a hot car.
