// Legion Go 2 lapdock: a 3D-printed laptop shell around a 13–14" portable
// monitor, a compact USB keyboard with touchpad, and a USB-C hub. The Go 2
// connects with one USB-C cable.
//
// Every part size is a parameter. MEASURE YOUR PARTS and update the
// "Your parts" section before printing.
//
// Export one piece:  openscad -D 'part="tray_left"' -o tray_left.stl lapdock.scad
// Pieces: tray_left, tray_right, lid_left, lid_right, small_parts, assembly
//
// Frame (assembled, lid closed): X = width (left to right as you type),
// Y = depth (0 = front edge, D = hinge edge), Z = up (0 = table).

/* [Your parts: measure them] */
mon_w = 315;      // portable monitor body width
mon_h = 213;      // portable monitor body height
mon_t = 10.0;     // portable monitor body thickness (without cover/stand)
kb_w  = 231;      // keyboard width  (Perixx PERIBOARD-510 H: 230)
kb_d  = 161;      // keyboard depth  (510 H: 160)
kb_h  = 20;       // keyboard height at its tallest point (510 H: 17–20)

// Windows in the lid's side walls for the monitor's ports and buttons, as
// [from, to] in mm measured from the monitor's TOP edge. Set these to match
// your monitor.
port_windows_left  = [[45, 100], [115, 170]];
port_windows_right = [[45, 100], [115, 170]];

/* [Fit and wall settings] */
clr      = 0.6;   // clearance around each part
wall     = 2.4;   // outer walls
floor_t  = 2.4;   // base floor
rib_w    = 2.4;   // keyboard support ribs
kb_lift  = 6;     // keyboard sits this high on the rib grid (room for seam bolts)
kb_front = 9;     // gap between front wall and keyboard
kb_left  = 4;     // gap between left wall and keyboard
div_t    = 2.0;   // internal divider walls
cover_t  = 2.0;   // hub / rear cover plates
lip      = 4;     // how far the lid's front lip overlaps the monitor bezel
lip_t    = 1.6;   // front lip thickness
back_t   = 3;     // lid back flange thickness
back_ring = 16;   // width of the lid's back flange ring
gap      = 1.0;   // space between closed lid and base rim (felt pads)

/* [Hinges] */
hinge_x  = [0.15, 0.85];  // hinge centres as a fraction of the width
k_lid_w  = 9;     // lid knuckle width
k_base_w = 7;     // each base knuckle width
k_gap    = 0.4;   // side clearance between knuckles
bolt_d   = 4.4;   // M4 clearance hole

part = "assembly";
$fn = 48;
eps = 0.01;

// ---- Derived sizes -------------------------------------------------------
W  = mon_w + 2*clr + 2*wall;              // footprint shared by base and lid
D  = mon_h + 2*clr + 2*wall;
H  = kb_lift + kb_h + 1.5;                // keys sit 1.5 mm below the rim
Lt = lip_t + mon_t + clr + back_t;        // lid thickness
Zl = H + gap;                             // underside of closed lid
Zt = Zl + Lt;                             // top of closed lid
R  = Lt/2;                                // knuckle radius
Ay = D;                                   // hinge axis Y
Az = Zl + R;                              // hinge axis Z
seam = W/2;                               // print split line

kx0 = wall + kb_left;                     // keyboard pocket
kx1 = kx0 + kb_w + 2*clr;
ky0 = wall + kb_front;
ky1 = ky0 + kb_d + 2*clr;
hx0 = kx1 + div_t;                        // hub bay (right of keyboard)
ry0 = ky1 + div_t;                        // rear strip (behind keyboard)
rs_mid = (ry0 + D - wall)/2;
// Front/back split for small beds runs along the middle rib of the keyboard grid.
cell_ny = 4;
cell_h = (ky1 - ky0 - (cell_ny+1)*rib_w) / cell_ny;
split_rib = 3;     // which keyboard-grid rib (1-3, front to back) the split follows
y_split = ky0 + split_rib*(cell_h + rib_w) + rib_w/2;

hinges = [for (f = hinge_x) f*W];
function base_knuckles(hx) = [[hx - k_lid_w/2 - k_gap - k_base_w, hx - k_lid_w/2 - k_gap],
                              [hx + k_lid_w/2 + k_gap, hx + k_lid_w/2 + k_gap + k_base_w]];

assert(hx0 + 60 < W - wall, "Keyboard too wide: no room left for the hub bay");
assert(ry0 + 30 < D - wall, "Keyboard too deep: no room left for the rear cable strip");

// ---- Helpers -------------------------------------------------------------
module box(x0, x1, y0, y1, z0, z1) { translate([x0, y0, z0]) cube([x1-x0, y1-y0, z1-z0]); }
module x_cyl(x0, x1, y, z, r) { translate([x0, y, z]) rotate([0, 90, 0]) cylinder(r=r, h=x1-x0); }
module y_cyl(x, y0, y1, z, r) { translate([x, y0, z]) rotate([-90, 0, 0]) cylinder(r=r, h=y1-y0); }
module boss(x, y, z1, d=7) { translate([x, y, 0]) cylinder(d=d, h=z1); }
module pilot(x, y, z1) { translate([x, y, floor_t]) cylinder(d=2.6, h=z1); }

// 3 mm ledge on a wall's inner face that holds a cover; chamfered under so it prints.
module ledge(x0, x1, y0, y1) {
    z = H - cover_t;
    hull() {
        box(x0, x1, y0, y1, z - 0.6, z);
        // collapse the ledge back to the wall face 3 mm lower
        if (x1 - x0 > y1 - y0) {  // runs along X; wall is on the far Y side
            yw = (y0 < D/2) ? y0 : y1;
            box(x0, x1, yw - eps, yw + eps, z - 3.6, z - 3);
        } else {
            xw = (x0 < W/2) ? x0 : x1;
            box(xw - eps, xw + eps, y0, y1, z - 3.6, z - 3);
        }
    }
}

// ---- Base tray -----------------------------------------------------------
module cells(x0, x1) {
    n = max(1, round((x1 - x0) / 45));
    cw = (x1 - x0 - (n+1)*rib_w) / n;
    for (i = [0:n-1], j = [0:cell_ny-1])
        translate([x0 + rib_w + i*(cw + rib_w), ky0 + rib_w + j*(cell_h + rib_w), -1])
            cube([cw, cell_h, kb_lift + 2]);
}

module floor_cells(x0, x1, y0, y1, pitch=40) {
    nx = max(1, round((x1 - x0) / pitch)); ny = max(1, round((y1 - y0) / pitch));
    cw = (x1 - x0 - (nx-1)*rib_w) / nx; ch = (y1 - y0 - (ny-1)*rib_w) / ny;
    for (i = [0:nx-1], j = [0:ny-1])
        translate([x0 + i*(cw + rib_w), y0 + j*(ch + rib_w), -1]) cube([cw, ch, floor_t + 2]);
}

kb_bolts_y = [ky0 + 25, y_split - 22, y_split + 22, ky1 - 25];
ysplit_bolts_x = [25, 95, seam - 25, seam + 25, kx1 - 30];   // under the keyboard
hub_split_x = W - wall - 5;                                   // inside the right wall
rear_bolts_z = [7, H - cover_t - 7];
rear_screws = [[30, D - wall - 4.5], [110, D - wall - 4.5], [seam, ry0 + 11], [205, D - wall - 4.5]];
hub_screws  = [[hx0 + 4.5, wall + 4.5], [W - wall - 4.5, wall + 4.5],
               [hx0 + 4.5, D - wall - 4.5], [W - wall - 4.5, D - wall - 4.5],
               [W - wall - 4.5, D/2]];

module tray_solid() {
    // floor: solid ring along the walls and the seam, open grid elsewhere;
    // the keyboard area is replaced by the taller rib grid below
    difference() {
        box(0, W, 0, D, 0, floor_t);
        box(kx0, kx1, ky0, ky1, -1, floor_t + 1);
        floor_cells(hx0 + 3, W - wall - 8, wall + 8, y_split - 6);           // hub bay, front
        floor_cells(hx0 + 3, W - wall - 8, y_split + 6, D - wall - 8);       // hub bay, rear
        floor_cells(wall + 8, seam - 12, ry0 + 3, D - wall - 8);             // rear strip, left
        floor_cells(seam + 12, kx1 - 3, ry0 + 3, D - wall - 8);              // rear strip, right
    }
    // rib grid the keyboard rests on, with open cells between the ribs
    difference() {
        box(kx0, kx1, ky0, ky1, 0, kb_lift);
        cells(kx0, seam - 3);
        cells(seam + 3, kx1);
    }
    // outer walls
    difference() {
        box(0, W, 0, D, 0, H);
        box(wall, W - wall, wall, D - wall, -1, H + 1);
    }
    // keyboard | hub divider, full depth (cover support), and rear divider
    box(kx1, hx0, wall, D - wall, 0, H - cover_t);
    box(wall, kx1, ky1, ry0, 0, H - cover_t);
    // seam bolt blocks: under the keyboard, in the rear strip, in the front gap
    for (y = kb_bolts_y) box(seam - 10, seam + 10, y - 5, y + 5, 0, kb_lift);
    box(seam - 8, seam + 8, ry0 + 4, ry0 + 18, 0, H - cover_t);
    box(seam - 8, seam + 8, wall - eps, ky0 - 0.5, 0, H - 1);
    // front/back split: widened middle rib, bolt blocks under the keyboard and in the hub bay
    box(kx0, kx1, y_split - 3, y_split + 3, 0, kb_lift);
    for (x = ysplit_bolts_x) box(x - 5, x + 5, y_split - 10, y_split + 10, 0, kb_lift);
    box(hub_split_x - 5, W - wall, y_split - 8, y_split + 8, 0, H - cover_t);
    // cover ledges
    ledge(wall, kx1, D - wall - 3, D - wall);                // rear wall, rear strip
    ledge(wall, wall + 3, ry0, D - wall);                    // left wall, rear strip
    ledge(W - wall - 3, W - wall, wall, D - wall);           // right wall, hub bay
    ledge(hx0, W - wall, wall, wall + 3);                    // front wall, hub bay
    ledge(hx0, W - wall, D - wall - 3, D - wall);            // rear wall, hub bay
    // cover screw bosses
    for (p = concat(rear_screws, hub_screws)) boss(p[0], p[1], H - cover_t);
    // hinge knuckles on the rear wall
    for (hx = hinges, k = base_knuckles(hx)) hull() {
        x_cyl(k[0], k[1], Ay, Az, R);
        box(k[0], k[1], D - wall, D, H - 12, H);
    }
}

module tray_cuts() {
    // seam bolts (M3) along X
    for (y = kb_bolts_y) x_cyl(seam - 11, seam + 11, y, kb_lift/2, 1.7);
    for (z = rear_bolts_z) x_cyl(seam - 9, seam + 9, ry0 + 11, z, 1.7);
    x_cyl(seam - 9, seam + 9, (wall + ky0)/2, H/2, 1.7);
    for (x = ysplit_bolts_x) y_cyl(x, y_split - 11, y_split + 11, kb_lift/2, 1.7);
    for (z = [8, H - cover_t - 6]) y_cyl(hub_split_x, y_split - 9, y_split + 9, z, 1.7);
    // cover screw pilots (M3 self-tapping)
    for (p = concat(rear_screws, hub_screws)) pilot(p[0], p[1], H);
    // windows in the keyboard | hub divider (rail on top for the cover; posts at the split)
    for (w = [[wall + 6, y_split - 6], [y_split + 6, ky1 - 6]]) box(kx1 - 1, hx0 + 1, w[0], w[1], kb_lift + 2, H - cover_t - 4);
    // cable passage from the rear strip into the hub bay
    box(kx1 - 1, hx0 + 1, ry0 + 3, D - wall - 3, floor_t, H - cover_t - 5);
    // keyboard cable notches in the rear divider
    for (x = [40, 120, 200]) box(x - 7, x + 7, ky1 - 1, ry0 + 1, kb_lift, kb_lift + 12);
    // right wall: Go 2 + charger cables into the hub bay (closed on top by the cover)
    box(W - wall - 1, W + 1, 35, 75, H - cover_t - 14, H + 1);
    // both side walls near the rear: monitor cables
    box(-1, wall + 1, D - 40, D - 12, H - cover_t - 12, H + 1);
    box(W - wall - 1, W + 1, D - 40, D - 12, H - cover_t - 12, H + 1);
    // finger scoop in the front wall to lift the lid
    hull() for (x = [seam - 20, seam + 20]) translate([x, -1, H + 2]) rotate([-90, 0, 0]) cylinder(r=6, h=wall + 2);
    // hinge bolt holes
    for (hx = hinges) x_cyl(hx - 20, hx + 20, Ay, Az, bolt_d/2);
}

module tray() { difference() { tray_solid(); tray_cuts(); } }

// ---- Covers --------------------------------------------------------------
module countersink(x, y) {
    translate([x, y, -1]) cylinder(d=3.4, h=cover_t + 2);
    translate([x, y, cover_t - 1.8]) cylinder(d1=3.4, d2=6.6, h=1.8 + eps);
}
module rear_cover() {   // in assembled position
    translate([0, 0, H - cover_t]) difference() {
        box(wall + 0.3, kx1 + div_t/2 - 0.2, ky1, D - wall - 0.3, 0, cover_t);
        for (p = rear_screws) countersink(p[0], p[1]);
    }
}
module hub_cover() {
    translate([0, 0, H - cover_t]) difference() {
        box(kx1 + div_t/2 + 0.2, W - wall - 0.3, wall + 0.3, D - wall - 0.3, 0, cover_t);
        for (p = hub_screws) countersink(p[0], p[1]);
    }
}

// ---- Lid -----------------------------------------------------------------
splice_y = [back_ring/2, D/2, D - back_ring/2];
splice_dx = [-15, -7, 7, 15];

module lid_solid() {
    difference() {
        box(0, W, 0, D, Zl, Zt);
        // monitor pocket
        box(wall, W - wall, wall, D - wall, Zl + lip_t, Zt - back_t);
        // screen opening in the front lip
        box(wall + lip, W - wall - lip, wall + lip, D - wall - lip, Zl - 1, Zl + lip_t + 1);
        // back openings either side of a centre bar
        box(back_ring, W - back_ring, back_ring, D/2 - back_ring/2, Zt - back_t - 1, Zt + 1);
        box(back_ring, W - back_ring, D/2 + back_ring/2, D - back_ring, Zt - back_t - 1, Zt + 1);
        // port / button windows (measured from the monitor's top edge = front)
        for (w = port_windows_left)  box(-1, wall + 1, wall + clr + w[0], wall + clr + w[1], Zl + lip_t + 0.6, Zt - back_t);
        for (w = port_windows_right) box(W - wall - 1, W + 1, wall + clr + w[0], wall + clr + w[1], Zl + lip_t + 0.6, Zt - back_t);
    }
    // lid knuckles
    for (hx = hinges) hull() {
        x_cyl(hx - k_lid_w/2, hx + k_lid_w/2, Ay, Az, R);
        box(hx - k_lid_w/2, hx + k_lid_w/2, D - 12, D, Zl, Zt);
    }
}

module lid() {
    difference() {
        lid_solid();
        // clear the base knuckles
        for (hx = hinges, k = base_knuckles(hx)) box(k[0] - k_gap, k[1] + k_gap, D - R - 0.8, D + R + 1, Zl - 1, Zt + 1);
        for (hx = hinges) x_cyl(hx - 20, hx + 20, Ay, Az, bolt_d/2);
        // seam splice screws: M3 countersunk from inside the monitor pocket
        for (y = splice_y, dx = splice_dx) {
            translate([seam + dx, y, Zt - back_t - 1]) cylinder(d=3.4, h=back_t + 2);
            translate([seam + dx, y, Zt - back_t - eps]) cylinder(d1=6.6, d2=3.4, h=1.8);
        }
    }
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

// ---- Pieces --------------------------------------------------------------
module left_of(x)  { intersection() { children(); box(-50, x, -50, D + 50, -50, 200); } }
module right_of(x) { intersection() { children(); box(x, W + 50, -50, D + 50, -50, 200); } }
// Lid halves print back-down: flip over X and drop onto the bed.
module lid_print() { translate([0, D, Zt]) rotate([180, 0, 0]) children(); }

module front_of(y) { intersection() { children(); box(-50, W + 50, -50, y, -50, 200); } }
module back_of(y)  { intersection() { children(); box(-50, W + 50, y, D + 50, -50, 200); } }

// Halves: for beds of 230 x 165 mm or more, and no print-time limit.
if (part == "tray_left")  left_of(seam) tray();
if (part == "tray_right") translate([-seam, 0, 0]) right_of(seam) tray();
// Quarters: for the library's Prusa MK3S+ (5 h limit at its standard settings).
if (part == "tray_front_left")  front_of(y_split) left_of(seam) tray();
if (part == "tray_front_right") translate([-seam, 0, 0]) front_of(y_split) right_of(seam) tray();
if (part == "tray_rear_left")   translate([0, -y_split, 0]) back_of(y_split) left_of(seam) tray();
if (part == "tray_rear_right")  translate([-seam, -y_split, 0]) back_of(y_split) right_of(seam) tray();
if (part == "lid_left")   lid_print() left_of(seam) lid();
if (part == "lid_right")  translate([-seam, 0, 0]) lid_print() right_of(seam) lid();
if (part == "small_parts") {
    // hub cover turned lengthwise, rear cover, three lid splice plates
    translate([D - wall, -(kx1 + div_t/2) + 2, -(H - cover_t)]) rotate([0, 0, 90]) hub_cover();
    translate([-wall + 2, -ky1 + 90, -(H - cover_t)]) rear_cover();
    for (i = [0:2]) translate([-seam + 22 + i*48, -splice_y[i] + 150, -Zt]) splice_plate(splice_y[i]);
}
if (part == "base_assembled") { tray(); rear_cover(); hub_cover(); }
if (part == "lid_assembled")  { lid(); for (y = splice_y) splice_plate(y); }
if (part == "assembly") {
    color("dimgray") tray();
    color("silver") { rear_cover(); hub_cover(); }
    color("slategray") { lid(); for (y = splice_y) splice_plate(y); }
}
