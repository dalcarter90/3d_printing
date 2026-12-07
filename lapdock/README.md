# Legion Go 2 Lapdock

A 3D-printed laptop shell that turns the Legion Go 2 into a laptop. It holds a 14" portable
monitor in the lid, and a compact USB keyboard with touchpad and a USB-C hub in the base.
The Go 2 connects to the hub with one USB-C cable, and a wall charger powers everything,
including the Go 2.

![Lapdock open](images/lapdock_open.png)
![Base tray (covers off)](images/base_tray.png)

> **Status: v1. Designed and checked in software, but not yet built.** Every part size
> is a parameter at the top of `lapdock.scad`. Measure your monitor and keyboard, update
> those numbers, and run `./build.sh` before printing.

## Parts to buy

| Part | Requirement | Example |
|---|---|---|
| Portable monitor | 14", body about 315 × 213 × 10 mm, no attached kickstand, mini-HDMI + USB-C power | Thinlerain / Showscren 14" 1920×1200 class |
| Keyboard with touchpad | USB, fits in 231 × 161 × 20 mm | [Perixx PERIBOARD-510 H](https://perixx.com/products/periboard-510h) (230 × 160 × 17–20 mm) |
| USB-C hub | USB-C upstream, 100 W PD pass-through input, HDMI out, 2+ USB-A; fits a 76 × 200 × 23 mm bay | Any compact 5–7-in-1 hub |
| Charger | USB-C PD, 2 ports, ~100 W total (65 W to the hub, rest to the monitor) | Any 2-port GaN charger |
| Cables | Short right-angle HDMI → mini-HDMI, short USB-C → USB-C (monitor power) | |

Hardware:

| Qty | Part | Where |
|---|---|---|
| 14 | M3 × 20 socket-head bolts + M3 nuts | tray seams (centre and front/back) |
| 12 | M3 × 8 flat-head (countersunk) + M3 nuts | lid seam splice plates |
| 9 | M3 × 8 flat-head | cover plates (thread straight into the plastic) |
| 2 | M4 × 30 bolts, 2 nylon-lock nuts, 4 washers (+ spring/wave washers) | hinges |
| — | 1 mm felt pads, rubber feet | base rim corners (so the screen never touches), underside |
| — | CA glue or 2-part epoxy | tray seams |

## Wiring

```
Legion Go 2 ── USB-C ──► hub (hub bay, right side of base)
                          ├─ HDMI ──► monitor (mini-HDMI, through a lid side window)
                          ├─ USB-A ◄─ keyboard + touchpad
                          └─ PD in ◄─ charger port 1 (65 W+)
charger port 2 ── USB-C ──► monitor power port
```

- The Go 2, charger and hub cables leave through the slot in the right wall.
- The monitor's cables enter through the slots at the rear of each side wall.
- Most hubs have a short fixed cable, so the Go 2 sits right next to the base.
- Using your own USB4 dock instead: route the HDMI and keyboard cables out of the right
  slot and plug them into your dock instead of the hub.

## Printing (Arapahoe Libraries Prusa MK3S+)

The library's rules are 250 × 210 mm, under 5 hours, standard settings, and one request
at a time. The base is therefore split into quarters. The times below are PrusaSlicer 2.7
estimates for the MK3S+ (0.20 mm QUALITY, PLA, default 2 walls / 15 % infill, no supports):

| # | File | Time | Filament |
|---|---|---|---|
| 1 | `stl/tray_front_left.stl` | 4 h 07 m | 45 g |
| 2 | `stl/tray_front_right.stl` | 4 h 43 m | 49 g |
| 3 | `stl/tray_rear_left.stl` | 4 h 24 m | 45 g |
| 4 | `stl/tray_rear_right.stl` | 4 h 30 m | 45 g |
| 5 | `stl/lid_left.stl` | 3 h 47 m | 45 g |
| 6 | `stl/lid_right.stl` | 3 h 47 m | 45 g |
| 7 | `stl/small_parts.stl` (hub cover, rear cover, 3 lid splice plates) | 4 h 39 m | 68 g |

That's about 30 hours and 340 g in total. Every file is exported in its print orientation.

With a bed of at least 230 × 165 mm and no time limit, print `stl/tray_left.stl` and
`stl/tray_right.stl` instead of the four quarters (about 8 h each at 0.2 mm, or 4 h 40 m
at 0.3 mm DRAFT). The lid and small parts are the same either way.

## Assembly

1. **Tray.** Join the four quarters in this order:
   - Glue and bolt each front/back pair (M3 × 20 through the blocks along the split rib).
   - Join the left and right halves along the centre seam.
   - The bolts reach through the open grid cells, so do this before the keyboard goes in.
2. **Hub.** Put the hub in the right-hand bay and run its cable out of the right-wall slot.
3. **Keyboard.** Drop it into the pocket and feed its cable through a notch in the rear
   divider, along the rear strip, and into the hub.
4. **Covers.** Screw the rear and hub covers on.
5. **Lid.**
   - Slide the monitor into one lid half from the open seam side.
   - Slide the other half on.
   - Join the halves with the three splice plates on the back: flat-head screws from
     inside the monitor pocket, with nuts in the plate's hex pockets.
6. **Hinge.**
   - Line up the knuckles and push an M4 × 30 bolt through each hinge.
   - Fit washers and a nyloc nut. Spring or wave washers keep the friction steady.
   - Tighten until the lid holds its angle.
7. **Pads.** Put felt pads on the base rim's corners and rubber feet underneath.

## Checks run on this design

- Every piece fits a 250 × 210 mm bed and is a single watertight body.
- **Hinge sweep:** the lid was rotated against the base. It's collision-free from closed
  all the way to 180°.
- **Tipping:** with a ~0.8 kg lid and monitor, the base stays planted up to about 130°.
  Past that, a heavy monitor can tip it backward.
- **Clearances:** 0.6 mm around the monitor and keyboard. Keys sit 1.5 mm below the
  rim, and the screen is about 4 mm above the keys when closed.

## Known limits / to verify

- The monitor and keyboard dimensions are taken from listings and spec sheets, which
  disagree. Measure your parts.
- The monitor port windows (`port_windows_left/right`) are a guess. Set them to where
  your monitor's ports and buttons are.
- The hinge is printed PLA with friction from the bolt. It may loosen over time, so
  re-tighten the nut or add spring washers.
- The library prints in PLA. PETG would be tougher, especially for the hinge knuckles.
