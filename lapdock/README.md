# Legion Go 2 Lapdock

A 3D-printed laptop shell that turns the Legion Go 2 into a laptop:

- **Lid:** an UPERFECT GR14BU 14" 3K OLED touch monitor.
- **Base:** a Lenovo Multi-Device Wireless Keyboard (KB331U) and your UGREEN Revodok Pro hub.
- **Connection:** the Go 2 plugs into the hub with one USB-C cable.
- **Magnets, no tools:**
  - **Monitor:** it sits in the lid behind a front frame held on by magnets. Peel the
    frame off and the monitor lifts out.
  - **Hub:** it sits under two palm-rest panels, also held on by magnets. Lift them off,
    unplug, and the hub comes out.
- **Speakers:** two small speakers sit either side of the keyboard, playing through the
  hub's headphone jack and a little amp.

![Lapdock open](images/lapdock_open.png)
![Lid with the magnetic frame pulled off](images/lid_frame_off.png)
![Back: port windows and cable slots on the right](images/lapdock_back.png)
![Base with the palm-rest panels off: hub bay in front, keyboard behind, speaker grilles either side](images/base_tray.png)

> **Status: v3.2 (adds speakers in the base). Designed and checked in software, but not yet built.** Every part size
> is a parameter at the top of `lapdock.scad`. Every piece prints without supports, and
> still finishes in under 5 hours if the printer adds them anyway.
> - The hub is set to its measured 162 × 58 × 16 mm.
> - The monitor and keyboard are set to their spec sheets.
>
> Change the numbers and run `./build.sh` if yours measure differently. If a part
> doesn't fit, OpenSCAD stops with a message saying which one.

## Parts

| Part | Notes |
|---|---|
| UPERFECT GR14BU 14" OLED monitor | Spec size 310 × 216 × 7 mm, with the kickstand folded. Its ports are on the right edge and its buttons on the left. |
| Lenovo Multi-Device Wireless Keyboard (KB331U) | Spec size 255.8 × 106 × 5.6 mm. Take off the rubber tilt stand so it sits flat. It's wireless, so it needs no cable. |
| UGREEN Revodok Pro 12-in-1 hub | 162 × 58 × 16 mm (6.37 × 2.27 × 0.63"), 210 g. It sits centred in the palm-rest bay. The base height follows `hub_h`. |
| Charger | USB-C PD, 100 W, ideally with 2 ports (see Wiring). |
| Cables | Short USB-C to USB-C (monitor touch and power), and short HDMI to mini-HDMI (video). Right-angle plugs help. Each must be no more than 7 mm thick, because they run under the right speaker. Slim cables are safest. |

Hardware:

| Qty | Part | Where |
|---|---|---|
| 36 (buy a pack of 40–50) | 6 × 2 mm N52 neodymium disc magnets | 20 for the lid frame (10 in the shell, 10 in the frame), 16 for the palm-rest panels (8 in the panels, 8 in the base posts) |
| 12 | M3 × 20 socket-head bolts + M3 nuts | the tray's left/right seams (4 front, 8 under the keyboard) |
| 4 | M3 × 16 socket-head bolts + M3 nuts | the front/back seam, one per keyboard channel |
| 4 | M3 × 16 screws | the front/back seam at the side walls (they thread into the plastic) |
| 12 | M3 × 8 flat-head (countersunk) + M3 nuts | lid shell splice plates |
| 2 | M4 × 30 bolts, 2 nylon-lock nuts, 4 washers (+ spring/wave washers) | hinges |
| — | 1 mm felt pads, rubber feet | base rim corners (so the screen never touches the keys), front corners underneath (the hinge stop teeth are the rear feet) |
| — | CA glue (super glue) or 2-part epoxy | magnets, tray seams, frame dovetails |

Speakers (see [Speakers](#speakers)):

| Qty | Part | Notes |
|---|---|---|
| 2 | 40 × 20 × 5.8 mm micro speaker, 8 Ω, 2 W | PUI Audio AS04008CO-WR-R (Digi-Key, with wire leads) or any 40 × 20 mm 8 Ω 2 W speaker. Check that it's no more than 5.8 mm deep. |
| 1 | PAM8403 stereo amp board, 5 V, with volume knob | about 30 × 20 mm |
| 1 | 3.5 mm stereo plug with bare wires | hub headphone jack → amp input. A right-angle plug fits best. |
| 1 | USB-A plug with bare wires, or an old USB cable to cut | 5 V power for the amp from the hub |
| about 1 m | thin two-core wire (26–28 AWG) | to extend the speaker leads |
| — | hot glue or clear silicone | seals each speaker and pod |

## How the lid works

The lid has two layers:

- **Shell:** stays on the hinges. The monitor lies in it, screen facing out.
- **Front frame:** a ring around the screen. It overlaps the monitor's edge by 4 mm
  (`lip`) to hold it in.

The two layers are held together by:

- **10 magnet pairs** in the 8 mm walls: 4 along the top edge, 2 along the hinge edge,
  and 2 on each side clear of the port windows.
- **4 printed pins** on the frame's corners. They drop into holes in the shell, so the
  frame can't slide. The magnets only have to pull.

To take the monitor out:

1. Unplug its cables.
2. Hook a fingernail into the slot at the middle of the top edge.
3. Peel the frame off.
4. Lift the monitor out.

To put it back, lay the monitor in screen-out with its ports on the right, plug it in,
and press the frame on.

## Wiring

One cable from the Go 2 (option B):

```
Legion Go 2 ── USB-C ──► hub (palm-rest bay)
                          ├─ HDMI ───► monitor mini-HDMI    (video, up to 4K 60 Hz)
                          ├─ USB-C ──► monitor USB-C        (touch, and power if the hub port can)
                          ├─ USB-A ◄── keyboard receiver    (or use Bluetooth)
                          ├─ USB-A ──► amp power (5 V)
                          ├─ 3.5 mm ─► amp ──► left and right speakers
                          └─ PD in ◄── charger, 100 W
```

- The Go 2 cable and the charger come in through the slot in the right wall, beside the hub.
- The monitor cables leave the lid through its right-side port windows. They enter the
  base through the slot at the back of the right wall. They run along the floor of the
  trough beside the keyboard, under the right speaker pod, and through the notch in the
  divider into the hub bay.
- **Monitor power.** The OLED can draw more than a hub's USB-C data port supplies at
  full brightness. If it flickers or dims, power it from the charger's second port
  instead, using its other USB-C input.
- **For 120 Hz,** plug the monitor straight into the Go 2's second USB-C port instead
  of the hub (option A). You lose the single-cable setup, but get full refresh rate
  and touch over one cable.

## Speakers

Each trough beside the keyboard holds a sealed speaker pod in place of its plain cover.

- **Pod:** the top of the pod is the grille, and it sits on the same ledges as the
  cover.
  - A box hangs under the grille, with the speaker held face-up against it. The box
    gives each speaker about 16 cm³ of sealed air. Most laptops give theirs a cubic
    centimetre or two.
  - The box stops 7 mm above the floor, leaving a lane underneath for the monitor
    cables.
- **Electronics:** the hub's 3.5 mm headphone jack feeds a PAM8403 amp, powered from
  one of the hub's USB-A ports. The amp sits on a small printed plate at one end of the
  hub bay. The plate spans the floor grid, so the board can't drop through.
- **Wiring:** each speaker's wire leaves through a hole in the pod's back plate, runs
  forward under the pod, and goes through the divider notch into the hub bay.
- **Sound:** expect clear voices and game audio, but no real bass. These 40 mm drivers
  work from a few hundred hertz up.
- **In Windows:** choose the hub's audio output as the sound device.
  - Set the amp's knob about two-thirds up and use the Windows volume.
  - Optional: Equalizer APO (free) with a high-pass filter at about 300 Hz. It stops
    the drivers wasting power on bass they can't play, so they get louder before they
    distort.
- **Lid speakers (planned):** clip-on magnetic speaker bars for the lid, designed once
  the monitor arrives. Each would plug in beside the base speakers, through a capacitor
  so it plays only the treble. That way the highs come from the screen and the lows
  from the base.

The plain trough covers that print with pieces 1 and 2 are spares. Use them instead of
the pods if you skip the speakers.

## Printing (Arapahoe Libraries Prusa MK3S+)

The library's rules are 250 × 210 mm, under 5 hours, standard settings, and one request
at a time. Every file is exported in its print orientation and fits the bed as-is.

How the pieces split:

- **Base:** five pieces. The palm-rest half splits left/right at the centre, and the
  keyboard half splits into three. The seams are staggered like bricks, which makes the
  joined tray stiffer.
- **Lid shell:** two halves, joined permanently by splice plates.
- **Front frame:** two halves that glue into one ring. Each half prints with one
  palm-rest panel lying inside it, so they share a print.
- **Trough covers:** each front base piece prints with one of the two plain
  cable-trough covers beside it.
- **Speaker pods:** one print holds both pods (grille-down), their back plates and the
  amp plate.

The library won't change supports, so nothing here needs them:

- Sideways holes are teardrop-shaped.
- Ledges are 60° chamfers.
- Notches open at the top.
- The cable runs are open troughs with drop-in covers instead of bridged tunnels.

Each file was sliced both ways to make sure it stays under 5 hours even if the
library's profile turns supports on.

Times are PrusaSlicer 2.7 estimates for the MK3S+ (0.20 mm QUALITY, PLA, default
2 walls / 15 % infill):

| # | File | Size (mm) | No supports | Supports on | Filament |
|---|---|---|---|---|---|
| 1 | `stl/tray_front_left.stl` (+ left trough cover) | 164 × 157 × 22 | 4 h 34 m | 4 h 34 m | 50 g |
| 2 | `stl/tray_front_right.stl` (+ right trough cover) | 164 × 157 × 22 | 4 h 24 m | 4 h 29 m | 48 g |
| 3 | `stl/tray_rear_left.stl` | 98 × 127 × 37 | 3 h 43 m | 3 h 48 m | 40 g |
| 4 | `stl/tray_rear_middle_and_splices.stl` (+ 3 lid splice plates) | 183 × 113 × 22 | 4 h 07 m | 4 h 07 m | 42 g |
| 5 | `stl/tray_rear_right.stl` | 98 × 127 × 37 | 3 h 36 m | 3 h 46 m | 37 g |
| 6 | `stl/speaker_pods.stl` (2 pods, 2 back plates, amp plate) | 186 × 110 × 11 | 3 h 22 m | 3 h 22 m | 39 g |
| 7 | `stl/lid_left.stl` (shell) | 240 × 164 × 14 | 3 h 49 m | 3 h 50 m | 46 g |
| 8 | `stl/lid_right.stl` (shell) | 240 × 164 × 14 | 3 h 48 m | 3 h 49 m | 46 g |
| 9 | `stl/frame_left_and_door_left.stl` | 233 × 170 × 6 | 4 h 13 m | 4 h 13 m | 60 g |
| 10 | `stl/frame_right_and_door_right.stl` | 233 × 164 × 6 | 4 h 11 m | 4 h 11 m | 59 g |

That's about 40 hours and 467 g in total. The five base prints and the speaker pods
come to about 24 hours and 257 g.

- **Size:** the lapdock is 327 × 233 mm. The base is 22 mm tall.
- **Thickness closed:** about 37 mm, or 41 mm across the lid's splice plates.

Changing the hub size (`hub_h` especially) changes the base height and therefore these
times. Re-slice before you submit.

### Submitting to Arapahoe Libraries (Smoky Hill)

The request form is at <https://arapahoelibraries.org/3d-printing/>. Send one file per
request.

1. **Base and speakers first (prints 1–6).** These don't depend on the monitor, so
   they can start now.
2. **Lid and frame (prints 7–10) after the monitor arrives.** Measure it first (see
   *Known limits*), update `mon_w`/`mon_h`/`mon_t` if needed, and run `./build.sh`.

On the form:

| Field | Answer |
|---|---|
| Library Pickup | **Smoky Hill Library** |
| Guidelines / standard settings | Tick both "I agree" boxes. |
| How would you like to send your file? | Upload in form (every file is under 1 MB). |
| Upload your .stl file | One file from the table above. |
| File Resizing | **No.** The pieces must print at exactly 100 % or they won't fit together. |

Rules to plan around:

- **One request at a time.** Pick up each print (within two weeks of their email)
  before you submit the next.
- **No colour choice.** Pieces may come back in different colours. Paint or wrap them
  if that matters.
- **Group projects:** the library asks you to contact them first. Ten parts for one
  project probably counts, so it's worth a quick message or call to Smoky Hill. They
  may be able to queue the set together.
- **Holidays** can slow the turnaround.

## Assembly

1. **Magnets first.** Magnets are easiest to fit while the parts are still separate.
   Press each one into its pocket, flush with the surface, with a drop of CA glue.
   - **Polarity:** every magnet in the lid shell goes in with the same pole facing out,
     and every magnet in the frame with the other pole out. Then the frame attracts
     whichever way round it goes.
   - Do the panels the same way: one pole out on the base posts, the other on the panels.
   - **To get the polarity right:** stick a loose magnet onto one you've already glued
     in, mark its outward face with a marker, and glue it in on the matching part with
     the mark facing out.
2. **Tray.**
   - Glue and bolt the three rear pieces together. Use M3 × 20 bolts through the
     blocks under the keyboard, reaching in from the open channels.
   - Join the two front pieces the same way, reaching in from the open hub bay.
   - Join front to rear. Put M3 × 16 bolts through the divider, with heads in the hub
     bay and nuts in the keyboard channels. At each side wall, an M3 × 16 screw threads
     into the rear piece.
3. **Hub.** Set the hub between the four corner stops.
   - Plug in the HDMI, the monitor USB-C, the keyboard receiver and the charger.
   - Lay the monitor cables flat along the floor of the right trough, out through the
     slot at the back of the right wall.
   - Run the Go 2 cable out of the right-wall slot beside the hub.
4. **Speakers.**
   - **Build each pod:**
     1. Extend the speaker leads to about 40 cm.
     2. Set the speaker face-down in the collar under the grille.
     3. Run a bead of hot glue or silicone around its frame to seal it to the collar.
        Keep the glue off the cone.
     4. Thread the wire through the hole in the back plate.
     5. Run a bead of glue around the plate's lip and press the plate into the pod.
        Seal the wire hole with a dab of glue. The box must be airtight, or the sound
        goes thin.
   - **Fit the pods:** drop each pod onto its ledges, over the cables. Run its wire
     forward underneath and through the notch in the divider into the hub bay.
   - **Fit the amp:**
     - Stick the amp board onto its plate with double-sided tape.
     - Set the plate on the floor at the end of the hub bay nearest the hub's
       3.5 mm jack.
   - **Wire the amp:**
     - Connect the left and right speakers to the amp's outputs, both the same way
       round (+ to +).
     - Connect the 3.5 mm plug to the amp's input.
     - Connect 5 V from the USB-A plug to the amp's power pads: red is +, black is −.
   - **To lift a pod out later,** push it up from underneath through the floor grid.
   - **Skipping the speakers?** Drop the plain covers in instead.
5. **Keyboard.** Drop it into the pocket behind the hub bay.
6. **Lid shell.** Butt the two halves together and fit the three splice plates on the
   back: flat-head screws from inside the monitor pocket, with nuts in the plate's hex
   pockets.
7. **Frame.** Glue the two halves together at their dovetails, on a flat table so the
   ring stays flat. Check it on the shell before the glue sets.
8. **Hinge.**
   - Line up the knuckles and push an M4 × 30 bolt through each hinge.
   - Fit washers and a nyloc nut. Spring or wave washers keep the friction steady.
   - Tighten until the lid holds its angle.
9. **Monitor.** Lay it in the shell screen-out, ports on the right. Plug its cables in
   through the right-side windows, then press the frame on.
10. **Panels and pads.**
   - Drop the palm-rest panels on. Lift them off later with the finger scoop at the
     front.
   - Put felt pads on the base rim's corners and rubber feet under the front corners.
     The hinge stop teeth reach the table and act as the rear feet.

## Checks run on this design

- **Fit on the bed:** every print fits a 250 × 210 mm bed, every part is watertight,
  and each print slices in 4 h 35 m or less, with or without supports.
- **Interference checks (zero overlap):**
  - The monitor against the lid shell and frame.
  - The keyboard and hub against the base.
  - The frame against the shell.
  - The trough covers and speaker pods against the tray, panels and keyboard.
- **Speaker pods:** each leaves a clear lane 7.2 mm high under it for the monitor
  cables. A 40 × 20 × 5.8 mm speaker fits each pocket with zero overlap, and has about
  16 cm³ of sealed air behind it.
- **Hinge sweep:** the lid was rotated against the base. It's collision-free from
  closed to 135°.
- **Lid stop:** at 135° the lid rests on a printed tooth behind each base knuckle.
- **Tipping:** I used 590 g for the GR14BU, 210 g for the hub and about 300 g for the
  keyboard.
  - With those weights, the base would tip backward past about 157°.
  - The stop keeps the lid at 135°, short of that.
- **Clearances:**
  - 0.6 mm around the monitor, keyboard and hub.
  - Keys sit 1.5 mm below the rim.
  - The screen clears the keys by about 5.5 mm when closed.
  - The hub bay leaves about 28 mm in front of and behind the hub, and 79 mm at each
    end. A bolt block 11 mm deep sits at the centre of the front wall.

## Known limits / to verify

- **Monitor size.** The lid is sized from UPERFECT's spec, 310 × 216 × 7 mm.
  - The Amazon listing says 14 × 8 × 0.2" (356 × 203 × 5 mm). That looks like a rounded
    or packaging size: 14" is the screen diagonal, and no 14" panel is 203 mm tall.
  - When the monitor arrives, check it with a ruler before printing the lid. Set
    `mon_w`, `mon_h` and `mon_t` to what you measure.
  - If the body is thinner than 7 mm, stick thin foam pads on its back so it doesn't
    rattle.
- **Screen border.** Measure the black border around the screen. The frame covers
  4 mm (`lip`), and it shouldn't reach the picture or the touch area.
- **Port and button windows.** Set `port_windows_right` (ports) and `port_windows_left`
  (buttons), measured from the monitor's top edge.
  - The windows run all the way through the lid, so plugs thicker than the monitor
    still fit.
  - The side magnets move if they would land in a window: OpenSCAD stops and says so.
- **Hub ports.** A straight USB-C or HDMI plug plus its cable bend needs about 30 mm.
  Use right-angle plugs on the hub's long sides, or plug into its ends, where there's
  plenty of room.
- **Speakers.** Measure yours before printing the pods. Set `spk_l`, `spk_w` and `spk_t`
  in `lapdock.scad` and run `./build.sh`. OpenSCAD stops if the speaker won't fit.
  - Keep the monitor cables thin enough for the 7.2 mm lane (`cable_lane`).
  - If the amp hisses or whines, try another USB port for its power. A USB ground-loop
    isolator is the next fix.
- **Magnet strength.** Ten pairs of 6 × 2 mm magnets should hold firmly and still peel
  off from the nail slot.
  - **Too weak:** add more pairs. The positions are in `lid_mags` in `lapdock.scad`.
  - **Too strong:** leave a few pockets empty.
- The hinge is printed PLA with friction from the bolt. It may loosen over time, so
  re-tighten the nut or add spring washers.
- The library prints in PLA. PETG would be tougher, especially for the hinge knuckles,
  the stop teeth, and the base in a hot car.
