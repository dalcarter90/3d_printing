// Legion Go 2 lapdock, v2: a 3D-printed laptop shell around an UPERFECT
// GR14BU 14" OLED monitor, a Lenovo Multi-Device Wireless Keyboard (KB331U)
// and a UGREEN Revodok Pro hub. The Go 2 plugs into the hub with one cable.
//
// The hub sits under two palm-rest panels held on by magnets: lift them
// off, unplug, and the hub comes out. No screws. The monitor sits in the lid
// behind a front frame that is also held on by magnets: peel it off and the
// monitor lifts out.
//
// Every part size is a parameter. MEASURE YOUR PARTS (the hub especially)
// and update the "Your parts" section before printing.
//
// Export one piece:  openscad -D 'part="tray_front_left"' -o out.stl lapdock.scad
// Pieces: tray_front_left, tray_front_right, tray_rear_left,
//         tray_rear_middle_and_splices (with the lid splice plates), tray_rear_right,
//         lid_left, lid_right,
//         frame_left_and_door_left, frame_right_and_door_right,
//         speaker_pods (both pods, their back plates and the amp plate), assembly
//
// Frame (assembled, lid closed): X = width (left to right as you type),
// Y = depth (0 = front edge, D = hinge edge), Z = up (0 = table).

/* [Your parts: measure them] */
mon_w = 310;      // UPERFECT GR14BU body width  (spec: 310)
mon_h = 216;      // body height                 (spec: 216)
mon_t = 7.0;      // body thickness, kickstand folded (spec: 7)
kb_w  = 256;      // Lenovo KB331U width  (spec: 255.8)
kb_d  = 106;      // depth                (spec: 105.95)
kb_h  = 5.6;      // thickness, rubber stand removed (spec: 5.6)
hub_l = 162;      // UGREEN Revodok Pro 12-in-1: length (6.37")
hub_w = 58;       //                            width  (2.27")
hub_h = 16;       //                            height (0.63")

// Windows in the lid's side walls, as [from, to] in mm measured from the
// monitor's TOP edge. Right: the monitor's USB-C / mini-HDMI ports. Left:
// its buttons. Set these to match your monitor.
port_windows_left  = [[60, 110], [120, 170]];
port_windows_right = [[60, 110], [120, 170]];

/* [Fit and wall settings] */
clr      = 0.6;   // clearance around each part
wall     = 2.4;   // base outer walls
lid_wall = 8;     // lid walls, wide enough for the 6 mm frame magnets
floor_t  = 2.0;   // base floor
rib_w    = 2.0;   // keyboard support ribs
cover_t  = 2.0;   // drop-in covers over the cable troughs beside the keyboard
door_t   = 2.4;   // magnetic palm-rest panels
div_t    = 4;     // wall between the palm-rest bay and the keyboard
hub_back_min = 18;// minimum space behind the hub for its plugs
mag_d    = 6.2;   // pocket for 6 x 2 mm disc magnets (panels and lid frame)
mag_h    = 2.0;
frame_t  = 3;     // magnetic front frame of the lid
lip      = 4;     // how far the frame overlaps the monitor's edge (keep it on the black border)
pin_d    = 4;     // frame alignment pins (they stop it sliding; the magnets only pull)
back_t   = 3;     // lid back flange thickness
back_ring = 20;   // width of the lid's back flange ring, from the outer edge
gap      = 1.0;   // space between closed lid and base rim (felt pads)

/* [Speakers] */
// A sealed speaker pod drops into each cable trough in place of its plain
// cover: the cover becomes a grille and a box hangs under it, with room
// for the monitor cables underneath. Sized for a 40 x 20 x 5.8 mm, 8 ohm,
// 2 W micro speaker (PUI Audio AS04008CO-WR-R or similar). Measure yours.
speakers   = true;  // show the pods (true) or the plain covers (false) in the assembly
spk_l      = 40;    // speaker length, along the trough
spk_w      = 20;    // speaker width
spk_t      = 5.8;   // speaker depth, front face to the back of its magnet
pod_wall   = 1.6;   // pod walls and back plate
cable_lane = 7.2;   // clear height under the pods for the monitor cables

/* [Hinges] */
hinge_x  = [0.15, 0.85];  // hinge centres as a fraction of the width
k_lid_w  = 9;     // lid knuckle width
k_base_w = 7;     // each base knuckle width
k_gap    = 0.4;   // side clearance between knuckles
bolt_d   = 4.4;   // M4 clearance hole
stop_angle = 135; // the lid stops here, so a heavy monitor can't tip the base

rib_pitch = 50;   // keyboard support rib spacing
grid     = 30;    // floor window size
rear_split = 0.30;// rear piece split lines, as a fraction of the width

part = "assembly";
$fn = 48;
eps = 0.01;

// ---- Derived sizes -------------------------------------------------------
W  = mon_w + 2*clr + 2*lid_wall;          // footprint shared by base and lid
D  = mon_h + 2*clr + 2*lid_wall;
H  = floor_t + hub_h + 1.5 + door_t;      // base height
kb_z = H - 1.5 - kb_h;                    // keyboard rests on ribs at this height
Lt = frame_t + mon_t + clr + back_t;      // lid thickness
Zl = H + gap;                             // underside of closed lid (the frame)
fz = Zl + frame_t;                        // where the frame meets the lid shell
Zt = Zl + Lt;                             // top of closed lid
R  = Lt/2;                                // knuckle radius
Ay = D;                                   // hinge axis Y
Az = Zl + R;                              // hinge axis Z
seam = W/2;                               // left/right print split

kx0 = (W - kb_w - 2*clr)/2;               // keyboard pocket: centred, at the back
kx1 = W - kx0;
ky1 = D - wall - 1;
ky0 = ky1 - kb_d - 2*clr;
dy0 = ky0 - div_t;                        // palm bay runs from the front wall to here
y_split = dy0 + div_t/2;                  // front/back print split (middle of divider)

hx0 = seam - hub_l/2 - clr;  hx1 = seam + hub_l/2 + clr;   // hub footprint
hy0 = wall + (dy0 - wall - hub_w - 2*clr)/2;   hy1 = hy0 + hub_w + 2*clr;   // centred in the bay

tl1 = kx0 - rib_w;                        // left cable trough:  x wall .. tl1
tr0 = kx1 + rib_w;                        // right cable trough: x tr0 .. W - wall

hinges = [for (f = hinge_x) f*W];
function base_knuckles(hx) = [[hx - k_lid_w/2 - k_gap - k_base_w, hx - k_lid_w/2 - k_gap],
                              [hx + k_lid_w/2 + k_gap, hx + k_lid_w/2 + k_gap + k_base_w]];

assert(hy1 + hub_back_min <= dy0, "Hub too wide: not enough room behind it for its plugs");
assert(hy0 >= wall + 11 + 8, "Hub too wide: it would sit on the front seam bolts");
assert(hx1 - hx0 <= W - 2*wall - 40, "Hub too long for the palm-rest bay");
assert(tr0 + 15 < W - wall, "Keyboard too wide: no room for the right cable trough");
assert(kb_z - 4 - (floor_t + 3.5) >= 4, "Base too thin under the keyboard for the seam bolts");

// ---- Helpers -------------------------------------------------------------
module box(x0, x1, y0, y1, z0, z1) { translate([x0, y0, z0]) cube([x1-x0, y1-y0, z1-z0]); }
module x_cyl(x0, x1, y, z, r) { translate([x0, y, z]) rotate([0, 90, 0]) cylinder(r=r, h=x1-x0); }
module y_cyl(x, y0, y1, z, r) { translate([x, y0, z]) rotate([-90, 0, 0]) cylinder(r=r, h=y1-y0); }
// Horizontal holes are teardrops (pointed toward print-up, up = +1 or -1) so
// they print without supports even if the slicer has supports switched on.
module x_hole(x0, x1, y, z, r, up=1) { hull() { x_cyl(x0, x1, y, z, r); box(x0, x1, y - 0.01, y + 0.01, z + up*2*r - 0.01, z + up*2*r); } }
module y_hole(x, y0, y1, z, r, up=1) { hull() { y_cyl(x, y0, y1, z, r); box(x - 0.01, x + 0.01, y0, y1, z + up*2*r - 0.01, z + up*2*r); } }

// Ledge on a wall's inner face for a panel or cover to sit on (top at z),
// chamfered 60 degrees underneath so it prints without supports. `side` is
// the direction of the wall: "-x", "+x", "-y" or "+y".
module ledge(x0, x1, y0, y1, z, side) {
    w = (side == "-x" || side == "+x") ? x1 - x0 : y1 - y0;
    drop = 0.6 + w*tan(60);
    hull() {
        box(x0, x1, y0, y1, z - 0.6, z);
        if (side == "-y") box(x0, x1, y0 - eps, y0 + eps, z - drop - 0.6, z - drop);
        if (side == "+y") box(x0, x1, y1 - eps, y1 + eps, z - drop - 0.6, z - drop);
        if (side == "-x") box(x0 - eps, x0 + eps, y0, y1, z - drop - 0.6, z - drop);
        if (side == "+x") box(x1 - eps, x1 + eps, y0, y1, z - drop - 0.6, z - drop);
    }
}

// ---- Base tray -----------------------------------------------------------
// The tray prints as five pieces: the palm-bay half splits left/right at the
// centre, and the keyboard half splits into thirds, so the seams are staggered
// like bricks. The keyboard rests on ribs; the floor is an open grid.
xr = [rear_split*W, (1 - rear_split)*W]; // rear (keyboard half) split lines

// Channels between the keyboard support ribs. A 6 mm rib sits on each split.
function chans(x0, x1) = let(n = max(1, round((x1 - x0) / rib_pitch)), cw = (x1 - x0 - (n-1)*rib_w) / n)
    [for (i = [0:n-1]) [x0 + i*(cw + rib_w), x0 + i*(cw + rib_w) + cw]];
channels = concat(chans(kx0, xr[0] - 3), chans(xr[0] + 3, xr[1] - 3), chans(xr[1] + 3, kx1));
function mid(c) = (c[0] + c[1]) / 2;

xseam_kb_y = [ky0 + 22, ky1 - 22];        // rear split bolts, under the keyboard
troughs = [[wall, tl1], [tr0, W - wall]];
// speaker pods: between the cover ledges, clear of the side-wall bolt blocks
// at the front and the back ledge, above the cable lane
pod_z0 = floor_t + cable_lane;             // underside of a pod's back plate
pod_y0 = y_split + 8 + 0.3;
pod_y1 = D - wall - 2 - 0.3;
function pod_x(t) = [t[0] + 2.3, t[1] - 2.3];
spk_y  = (pod_y0 + pod_y1) / 2;            // speaker centred along the pod
assert(H - cover_t - (pod_z0 + pod_wall) >= spk_t + 2, "Speaker too deep for the pod: use a thinner one or lower cable_lane");
assert(spk_w + 0.6 <= pod_x(troughs[0])[1] - pod_x(troughs[0])[0] - 2*pod_wall, "Speaker too wide for the pod");
assert(spk_l + 4 <= pod_y1 - pod_y0 - 2*pod_wall, "Speaker too long for the pod");
// magnet posts for the palm-rest panels
mag_posts = [for (x = [wall + 10, seam - 16, seam + 16, W - wall - 10], y = [wall + 4.5, dy0 - 4]) [x, y]];

module tray_shell() {
    difference() {
        box(0, W, 0, D, 0, H);
        // palm-rest bay; the panels sit on top and overlap half the divider
        box(wall, W - wall, wall, dy0, floor_t, H + 1);
        box(wall, W - wall, wall, y_split, H - door_t, H + 1);
        // keyboard pocket and the channels under it
        box(kx0, kx1, ky0, ky1, kb_z, H + 1);
        for (c = channels) box(c[0], c[1], ky0, ky1, floor_t, kb_z + eps);
        // cable troughs beside the keyboard, closed by drop-in covers that
        // also cover the back half of the divider
        for (t = troughs) {
            box(t[0], t[1], ky0, D - wall, floor_t, H + 1);
            box(t[0], t[1], y_split, D - wall, H - cover_t, H + 1);
        }
        // open-grid floor (saves plastic and print time; push the trough
        // covers up from underneath through it)
        floor_grid(wall + 3, W - wall - 3, wall + 3, dy0 - 3);
        for (c = concat(channels, troughs)) floor_grid(c[0] + 2, c[1] - 2, ky0 + 2, ky1 - 2);
    }
}

// Windows through the floor, about grid x grid mm, with 3 mm bars between.
module floor_grid(x0, x1, y0, y1) {
    nx = max(1, round((x1 - x0) / grid));  ny = max(1, round((y1 - y0) / grid));
    cx = (x1 - x0 - (nx - 1)*3) / nx;      cy = (y1 - y0 - (ny - 1)*3) / ny;
    for (i = [0:nx-1], j = [0:ny-1])
        box(x0 + i*(cx + 3), x0 + i*(cx + 3) + cx, y0 + j*(cy + 3), y0 + j*(cy + 3) + cy, -1, floor_t + eps);
}

module tray_adds() {
    // centre seam bolt blocks in the palm bay (front, and against the divider)
    box(seam - 8, seam + 8, wall - eps, wall + 11, 0, H - door_t);
    box(seam - 8, seam + 8, dy0 - 6, ky0 + eps, 0, H - door_t);
    // rear split bolt blocks under the keyboard
    for (x = xr, y = xseam_kb_y) box(x - 8, x + 8, y - 5, y + 5, 0, kb_z);
    // front/back split blocks: behind the divider in every channel, and at
    // both side walls
    for (c = channels) box(mid(c) - 5, mid(c) + 5, ky0 - eps, ky0 + 10, 0, kb_z);
    box(wall - eps, wall + 10, y_split - 8, y_split + 8, 0, H - door_t);
    box(W - wall - 10, W - wall + eps, y_split - 8, y_split + 8, 0, H - door_t);
    // hub corner stops (low, so cables can pass along the sides), tied to the
    // floor grid by strips
    for (x = [hx0, hx1], y = [hy0, hy1])
        translate([x, y, 0]) difference() {
            translate([-6, -6, 0]) cube([12, 12, floor_t + 4]);
            box(x == hx0 ? 0 : -7, x == hx0 ? 7 : 0, y == hy0 ? 0 : -7, y == hy0 ? 7 : 0, floor_t, 10);
        }
    for (y = [hy0, hy1]) box(hx0 - 6, hx1 + 6, y - 2.9, y + 0.1, 0, floor_t);
    for (x = [hx0, hx1]) box(x - 1.4, x + 1.6, hy0 - 3.1, hy1 + 3.1, 0, floor_t);
    // panel ledges along the front and side walls of the palm bay
    ledge(wall, W - wall, wall, wall + 3, H - door_t, "-y");
    ledge(wall, wall + 3, wall, dy0, H - door_t, "-x");
    ledge(W - wall - 3, W - wall, wall, dy0, H - door_t, "+x");
    // trough cover ledges, on both long sides and the back
    for (t = troughs) {
        ledge(t[0], t[0] + 2, ky0, D - wall, H - cover_t, "-x");
        ledge(t[1] - 2, t[1], ky0, D - wall, H - cover_t, "+x");
        ledge(t[0], t[1], D - wall - 2, D - wall, H - cover_t, "+y");
    }
    // magnet posts, each tied to the nearest wall by a floor strip
    for (p = mag_posts) {
        translate([p[0], p[1], 0]) cylinder(d=10, h=H - door_t);
        box(p[0] - 2, p[0] + 2, p[1] < D/2 ? wall - eps : p[1], p[1] < D/2 ? p[1] : dy0 + eps, 0, floor_t);
    }
    // hinge knuckles on the rear wall, each with a lid stop behind it
    for (hx = hinges, k = base_knuckles(hx)) {
        hull() {
            x_cyl(k[0], k[1], Ay, Az, R);
            box(k[0], k[1], D - wall, D, H - 12, H);
        }
        lid_stop(k[0], k[1]);
    }
}

// Lid stop: a tooth behind the knuckle whose sloped face lies where the lid's
// back lands at stop_angle, so the lid rests flat against it. It runs down to
// the table, so it prints without supports and works as a rear foot.
module lid_stop(x0, x1) {
    n = [sin(stop_angle), cos(stop_angle)];       // lid back-face normal (y, z)
    t = [-cos(stop_angle), sin(stop_angle)];      // along the lid toward its front
    p0 = [Ay, Az] + R*n;  p1 = p0 + 14*t;
    translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(x1 - x0)
        polygon([[D - wall/2, 0], [D - wall/2, H - 12], [D, H], p0, p1, [p1[0], 0]]);
}

module tray_cuts() {
    // centre seam of the front pieces: M3 x 20 bolts + nuts along X, reached
    // from the open palm bay
    for (z = [7, H - door_t - 6]) {
        x_hole(seam - 9, seam + 9, wall + 5.5, z, 1.7);
        x_hole(seam - 9, seam + 9, dy0 - 2.5, z, 1.7);
    }
    // rear splits: M3 x 20 bolts + nuts along X, reached from the channels
    for (x = xr, y = xseam_kb_y, z = [floor_t + 3, kb_z - 4.5]) x_hole(x - 9, x + 9, y, z, 1.7);
    // front/back split: M3 x 16 bolts + nuts along Y through the divider,
    // heads in the palm bay, nuts in the channels
    for (c = channels) y_hole(mid(c), dy0 - 1, ky0 + 11, 7, 1.7);
    // at the side walls the screw threads into a 2.6 mm pilot hole in the
    // rear piece instead of a nut
    for (x = [wall + 5, W - wall - 5], z = [7, H - door_t - 6]) {
        y_hole(x, y_split - 9, y_split, z, 1.7);
        y_hole(x, y_split - eps, y_split + 9, z, 1.3);
    }
    // magnet pockets on the posts
    for (p = mag_posts) translate([p[0], p[1], H - door_t - mag_h]) cylinder(d=mag_d, h=mag_h + 1);
    // keep the hinge knuckles out of the keyboard pocket
    box(kx0, kx1, ky0, ky1, kb_z, H + 1);
    // cable notches, all open at the top so they need no supports and the
    // cables drop in from above:
    // divider: palm bay -> right cable trough (under the panel and cover),
    // clear of the panel magnet post
    box(tr0 + 1, W - wall - 15, dy0 - 1, ky0 + 1, floor_t + 2, H + 1);
    // divider: palm bay -> left trough, for the left speaker's wire
    box(tl1 - 10, tl1 - 4, dy0 - 1, ky0 + 1, floor_t + 2, H + 1);
    // right wall: Go 2 cable and charger into the palm bay
    box(W - wall - 1, W + 1, hy0 + 6, hy1 - 6, floor_t + 3, H + 1);
    // right wall near the back: monitor cables into the right trough
    box(W - wall - 1, W + 1, D - 50, D - 12, floor_t + 1, H + 1);
    // finger scoop in the front wall to lift the lid or the palm-rest panels
    hull() for (x = [seam - 22, seam + 22]) translate([x, -1, H + 2]) rotate([-90, 0, 0]) cylinder(r=door_t + 4, h=wall + 2);
    // hinge bolt holes
    for (hx = hinges) x_hole(hx - 20, hx + 20, Ay, Az, bolt_d/2);
}

module tray() { difference() { union() { tray_shell(); tray_adds(); } tray_cuts(); } }

// ---- Palm-rest panels (magnetic) ----------------------------------------
module door(side) {   // assembled position
    x0 = side == "left" ? wall + 0.3 : seam + 0.2;
    x1 = side == "left" ? seam - 0.2 : W - wall - 0.3;
    difference() {
        box(x0, x1, wall + 0.3, y_split - 0.3, H - door_t, H);
        // vent slots over the hub
        for (y = [hy0 + 6 : 7 : hy1 - 9]) box(max(x0 + 10, hx0 + 6), min(x1 - 10, hx1 - 6), y, y + 3, H - door_t - 1, H + 1);
        // magnet pockets underneath
        for (p = mag_posts) if (p[0] > x0 && p[0] < x1)
            translate([p[0], p[1], H - door_t - 1]) cylinder(d=mag_d, h=mag_h + 1);
    }
}

// Drop-in covers over the cable troughs (assembled position).
module trough_cover(t) { box(t[0] + 0.25, t[1] - 0.25, y_split + 0.25, D - wall - 0.25, H - cover_t, H); }

// ---- Speaker pods ----------------------------------------------------------
// A pod is a trough cover with a sealed box under it. The speaker sits face
// up in a collar under the grille; a back plate closes the box. Its wire
// leaves through the back plate into the cable lane and runs forward
// through the divider notch to the amp in the palm-rest bay.
module grille(cx, cy) {     // hex grid of holes over the speaker cone
    r = (spk_w - 5) / 2;  a = (spk_l - spk_w) / 2;   // stadium: half-width, half-length of the straight part
    for (j = [-8:8], i = [-4:4]) {
        x = i*3.2 + (j % 2 == 0 ? 0 : 1.6);  y = j*2.77;
        if (sqrt(x*x + pow(max(abs(y) - a, 0), 2)) <= r - 1.1)
            translate([cx + x, cy + y, H - cover_t - 1]) cylinder(d=2.2, h=cover_t + 2, $fn=16);
    }
}
module speaker_pod(t) {     // assembled position
    px = pod_x(t);  cx = (px[0] + px[1]) / 2;
    zt = H - cover_t;       // underside of the grille plate
    cy0 = spk_y - spk_l/2 - 2;  cy1 = spk_y + spk_l/2 + 2;   // collar
    difference() {
        union() {
            trough_cover(t);
            box(px[0], px[1], pod_y0, pod_y1, pod_z0 + pod_wall, zt + eps);
        }
        difference() {
            box(px[0] + pod_wall, px[1] - pod_wall, pod_y0 + pod_wall, pod_y1 - pod_wall, pod_z0, zt);
            box(px[0], px[1], cy0, cy1, zt - 3, zt + 1);
        }
        box(cx - spk_w/2 - 0.3, cx + spk_w/2 + 0.3, spk_y - spk_l/2 - 0.3, spk_y + spk_l/2 + 0.3, zt - 4, zt);
        grille(cx, spk_y);
    }
}
module pod_back(t) {        // assembled position; the lip fits inside the pod walls
    px = pod_x(t);  cx = (px[0] + px[1]) / 2;
    i0 = pod_wall + 0.25;  i1 = i0 + 1.2;
    difference() {
        union() {
            box(px[0], px[1], pod_y0, pod_y1, pod_z0, pod_z0 + pod_wall);
            box(px[0] + i0, px[1] - i0, pod_y0 + i0, pod_y1 - i0, pod_z0 + pod_wall - eps, pod_z0 + pod_wall + 1.5);
        }
        box(px[0] + i1, px[1] - i1, pod_y0 + i1, pod_y1 - i1, pod_z0 + pod_wall, pod_z0 + pod_wall + 2);
        // speaker wire hole near the front, straight down into the cable lane
        translate([cx, pod_y0 + pod_wall + 4, pod_z0 - 1]) cylinder(d=3, h=pod_wall + 4);
    }
}
// Tray for the amp board: spans the floor-grid bars so it can't drop through.
amp_plate_size = [50, 40];
module amp_plate() { difference() { box(0, amp_plate_size[0], 0, amp_plate_size[1], 0, 2.4); box(1.6, amp_plate_size[0] - 1.6, 1.6, amp_plate_size[1] - 1.6, 1.2, 3); } }

// ---- Lid -----------------------------------------------------------------
// Two layers: a shell on the hinges that the monitor lies in, and a front
// frame around the screen held on by magnets in both. Pins at the corners
// locate the frame; a fingernail slot at the front lets you peel it off.
fband = lid_wall + clr + lip;             // width of the frame's band
splice_y = [(lid_wall + back_ring)/2, D/2, D - (lid_wall + back_ring)/2];
splice_dx = [-15, -7, 7, 15];
side_mag_y = [lid_wall + clr + 30, D - lid_wall - clr - 22];
lid_mags = concat(
    [for (f = [0.12, 0.37, 0.63, 0.88]) [f*W, lid_wall/2]],           // top edge
    [for (f = [0.33, 0.67]) [f*W, D - lid_wall/2]],                   // hinge edge
    [for (x = [lid_wall/2, W - lid_wall/2], y = side_mag_y) [x, y]]); // sides
lid_pins = [for (x = [lid_wall/2, W - lid_wall/2], y = [lid_wall/2, D - lid_wall/2]) [x, y]];
function clear_of(y, ws) = len([for (w = ws) if (y - lid_wall - clr + 5 > w[0] && y - lid_wall - clr - 5 < w[1]) 1]) == 0;
assert(len([for (y = side_mag_y) if (!clear_of(y, concat(port_windows_left, port_windows_right))) 1]) == 0,
       "A side magnet of the lid falls in a port window: move side_mag_y");
// the frame steps around both base knuckles of each hinge
function hinge_notch(hx) = [hx - k_lid_w/2 - 2*k_gap - k_base_w, hx + k_lid_w/2 + 2*k_gap + k_base_w];

module shell_solid() {
    difference() {
        box(0, W, 0, D, fz, Zt);
        box(lid_wall, W - lid_wall, lid_wall, D - lid_wall, fz - 1, Zt - back_t);   // monitor pocket
        box(back_ring, W - back_ring, back_ring, D/2 - back_ring/2, Zt - back_t - 1, Zt + 1);
        box(back_ring, W - back_ring, D/2 + back_ring/2, D - back_ring, Zt - back_t - 1, Zt + 1);
        // side windows for the buttons (left) and ports (right), open to the
        // back so plug bodies thicker than the monitor still fit
        for (w = port_windows_left)  box(-1, lid_wall + 1, lid_wall + clr + w[0], lid_wall + clr + w[1], fz - 1, Zt + 1);
        for (w = port_windows_right) box(W - lid_wall - 1, W + 1, lid_wall + clr + w[0], lid_wall + clr + w[1], fz - 1, Zt + 1);
    }
    for (hx = hinges) hull() {
        x_cyl(hx - k_lid_w/2, hx + k_lid_w/2, Ay, Az, R);
        box(hx - k_lid_w/2, hx + k_lid_w/2, D - R - 0.8, D, fz, Zt);
    }
}

module shell() {
    difference() {
        shell_solid();
        for (hx = hinges, k = base_knuckles(hx)) box(k[0] - k_gap, k[1] + k_gap, D - R - 0.8, D + R + 1, Zl - 1, Zt + 1);
        for (hx = hinges) x_hole(hx - 20, hx + 20, Ay, Az, bolt_d/2, up=-1);
        // seam splice screws: M3 countersunk from inside the monitor pocket
        for (y = splice_y, dx = splice_dx) {
            translate([seam + dx, y, Zt - back_t - 1]) cylinder(d=3.4, h=back_t + 2);
            translate([seam + dx, y, Zt - back_t - eps]) cylinder(d1=6.6, d2=3.4, h=1.8);
        }
        // magnet pockets and pin holes in the face the frame sits against
        for (p = lid_mags) translate([p[0], p[1], fz - eps]) cylinder(d=mag_d, h=mag_h + 0.2);
        for (p = lid_pins) translate([p[0], p[1], fz - eps]) cylinder(d=pin_d + 0.4, h=3.2);
        // fingernail slot above the frame's top edge, for peeling it off
        box(seam - 15, seam + 15, -1, 2, fz - eps, fz + 1.5);
    }
}

module frame() {
    difference() {
        box(0, W, 0, D, Zl, fz);
        box(fband, W - fband, fband, D - fband, Zl - 1, fz + 1);                    // screen opening
        // under the side windows the frame stops at the monitor's edge
        for (w = port_windows_left)  box(-1, lid_wall + clr, lid_wall + clr + w[0], lid_wall + clr + w[1], Zl - 1, fz + 1);
        for (w = port_windows_right) box(W - lid_wall - clr, W + 1, lid_wall + clr + w[0], lid_wall + clr + w[1], Zl - 1, fz + 1);
        for (hx = hinges) box(hinge_notch(hx)[0], hinge_notch(hx)[1], D - R - 0.8, D + 1, Zl - 1, fz + 1);
        for (p = lid_mags) translate([p[0], p[1], fz - mag_h - 0.2]) cylinder(d=mag_d, h=mag_h + 1);
    }
    for (p = lid_pins) translate([p[0], p[1], fz - eps]) cylinder(d=pin_d, h=2.8);
}

// The frame prints in two halves joined by glued dovetails across the seam.
module dovetails(c) {
    for (yc = [fband/2, D - fband/2]) translate([0, 0, Zl - c]) linear_extrude(frame_t + 2*c)
        polygon([[seam - 1, yc - 3 - c], [seam + 6 + c, yc - 4.5 - c], [seam + 6 + c, yc + 4.5 + c], [seam - 1, yc + 3 + c]]);
}
module frame_half(side) {
    if (side == "left") union() { clip(-50, seam, -50, D + 50) frame(); intersection() { frame(); dovetails(0); } }
    else difference() { clip(seam, W + 50, -50, D + 50) frame(); dovetails(0.15); }
}

module splice_plate(y) {  // assembled position, on the lid's back
    difference() {
        box(seam - 21, seam + 21, y - 6, y + 6, Zt, Zt + 4);
        for (dx = splice_dx) {
            translate([seam + dx, y, Zt - 1]) cylinder(d=3.4, h=6);
            translate([seam + dx, y, Zt + 4 - 2.5]) cylinder(d=6.4, h=3, $fn=6);   // M3 nut trap
        }
    }
}

// ---- Pieces (exported in print orientation) ------------------------------
module clip(x0, x1, y0, y1) { intersection() { children(); box(x0, x1, y0, y1, -50, 200); } }
// lid: back flange down, turned 90 degrees so its long side runs along the
// MK3S's 250 mm X axis
module flip_lid()  { translate([D + R, 0, 0]) rotate([0, 0, 90]) translate([0, D, Zt]) rotate([180, 0, 0]) children(); }
module flip_door() { translate([0, D, H]) rotate([180, 0, 0]) children(); }        // top face down

// the trough covers print beside the front pieces, turned to lie along X
module cover_print(t, x, y) {
    translate([x, y + (t[1] - t[0] - 0.5), -(H - cover_t)]) rotate([0, 0, -90]) translate([-(t[0] + 0.25), -(y_split + 0.25), 0]) trough_cover(t);
}
if (part == "tray_front_left")   { clip(-50, seam, -50, y_split) tray(); cover_print(troughs[0], 10, y_split + 6); }
if (part == "tray_front_right")  { translate([-seam, 0, 0]) clip(seam, W + 50, -50, y_split) tray(); cover_print(troughs[1], 10, y_split + 6); }
if (part == "tray_rear_left")    translate([0, -y_split, 0]) clip(-50, xr[0], y_split, D + 50) tray();
if (part == "tray_rear_middle_and_splices") {
    translate([-xr[0], -y_split, 0]) clip(xr[0], xr[1], y_split, D + 50) tray();
    // the three lid splice plates print beside it
    for (i = [0:2]) translate([xr[1] - xr[0] + 10 - (seam - 21), i*20 - (splice_y[i] - 6), -Zt]) splice_plate(splice_y[i]);
}
if (part == "tray_rear_right")   translate([-xr[1], -y_split, 0]) clip(xr[1], W + 50, y_split, D + 50) tray();
if (part == "lid_left")   flip_lid() clip(-50, seam, -50, D + 50) shell();
if (part == "lid_right")  flip_lid() translate([-seam, 0, 0]) clip(seam, W + 50, -50, D + 50) shell();
// a frame half lies screen-side down, turned so its long side runs along X;
// the palm-rest panel (top face down) prints inside it
door_dy = y_split - wall - 0.6;
module door_print(side, x, y) {
    x0 = side == "left" ? wall + 0.3 : seam + 0.2;
    translate([x - x0, y - (D - y_split + 0.3), 0]) flip_door() door(side);
}
if (part == "frame_left_and_door_left") {
    translate([D, 0, -Zl]) rotate([0, 0, 90]) frame_half("left");
    door_print("left", fband + 20, fband + 5);
}
if (part == "frame_right_and_door_right") {
    translate([0, W, -Zl]) rotate([0, 0, -90]) frame_half("right");
    door_print("right", fband + 20, fband + 5);
}
// speaker pods grille-down, their back plates flat, and the amp plate
module pod_print(t, x, y) { translate([x - (t[0] + 0.25), y + (D - wall - 0.25), H]) rotate([180, 0, 0]) speaker_pod(t); }
module back_print(t, x, y) { translate([x - pod_x(t)[0], y - pod_y0, -pod_z0]) pod_back(t); }
pod_pw = troughs[0][1] - troughs[0][0] - 0.5;          // pod plate width
if (part == "speaker_pods") {
    for (i = [0:1]) pod_print(troughs[i], i*(pod_pw + 6), 0);
    for (i = [0:1]) back_print(troughs[i], 2*(pod_pw + 6) + i*(pod_x(troughs[i])[1] - pod_x(troughs[i])[0] + 6), 0);
    translate([2*(pod_pw + 6) + 2*(pod_x(troughs[0])[1] - pod_x(troughs[0])[0] + 6), 0, 0]) amp_plate();
}
module trough_fill() { for (t = troughs) if (speakers) { speaker_pod(t); pod_back(t); } else trough_cover(t); }
if (part == "pods_only") for (t = troughs) { speaker_pod(t); pod_back(t); }
if (part == "tray_only") tray();
if (part == "doors_only") { door("left"); door("right"); }
if (part == "shell_only") { shell(); for (y = splice_y) splice_plate(y); }
if (part == "frame_only") { frame_half("left"); frame_half("right"); }
if (part == "covers_only") for (t = troughs) trough_cover(t);
if (part == "base_assembled") { tray(); door("left"); door("right"); trough_fill(); }
if (part == "lid_assembled")  { shell(); frame(); for (y = splice_y) splice_plate(y); }
if (part == "assembly") {
    color("dimgray") tray();
    color("silver") { door("left"); door("right"); trough_fill(); }
    color("slategray") { shell(); for (y = splice_y) splice_plate(y); }
    color("lightslategray") frame();
}
echo(str("W=", W, " D=", D, " H=", H, " Lt=", Lt, " Ay=", Ay, " Az=", Az,
         " fz=", fz, " Zt=", Zt, " kb_z=", kb_z, " kx0=", kx0, " ky0=", ky0,
         " hub bay x ", hx0, "..", hx1, " y ", hy0, "..", hy1, " (room in front ", hy0 - wall - 11, ", behind ", dy0 - hy1, ")"));
