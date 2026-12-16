// QR code plate - model of the QR Code Generator (https://github.com/michaelhq/qr-code-generator)
// License: MIT (see LICENSE). Type icons: Font Awesome Free 7.2.0, CC BY 4.0 (see icons/LICENSE.md).
//
// The QR code itself is encoded in the browser (Nayuki QR code generator library) and passed in as
// qr = string of "0" and "1", row by row from the top (qr_size x qr_size modules).
// Parts (part): plate, code, icon, frame, stand ("all" = everything except the stand).
// Surface: raised = code on top of the plate; flat = code as an inlay, flush with the plate top;
// recessed = inlay below the plate top.
// Coordinates: code centred at the origin, plate top at z = base_h; the stand is a separate object.

/* [Design] */
// QR code object (without it, a flat or recessed surface leaves the code as an engraving in the plate)
code = true;
// Shape of the modules. Squares: single squares (touching at 100 %). Blocks: connected areas with rounded inner and outer corners. Capsules: runs of modules as bars
module_style = "squares"; // [squares:Squares, blocks:Blocks, dots:Dots, capsules_h:Capsules horizontal, capsules_v:Capsules vertical]
// Module size in percent of the grid (squares, dots, capsules: width of the bars)
module_size = 100; // [35:5:100]
// Rounding in percent (squares, blocks, capsules)
module_rounding = 0; // [0:10:100]
// Diagonal bridges: connect modules that touch only at a corner (squares at 100 % and blocks)
diagonal_bridges = false;
// Width of the diagonal bridges in mm (at most a third of a module)
bridge_width = 0.6; // [0.2:0.1:3]
// Rounding of the outer ring of the three finder patterns in percent (0 = square, 35 = light, 65 = medium, 100 = circle)
finder_border = 0; // [0:5:100]
// Rounding of the centre of the finder patterns in percent (0 = square, 35 = light, 65 = medium, 100 = circle)
finder_centre = 0; // [0:5:100]

/* [Icon] */
// Icon of the content type next to the code (on the plate)
icon = false;
// Side of the code where the icon is placed; the plate is extended on this side
icon_position = "bottom"; // [bottom:Bottom, top:Top, left:Left, right:Right]
// Icon size: 100 % = a third of the code size
icon_size = 66; // [33:1:100]

/* [Geometry] */
// Side length of the QR code including the quiet zone, in mm
size = 50; // [15:1:250]
// Quiet zone (light border) around the code, in modules. The standard asks for 4; 2 is usually enough on a plate
quiet_zone = 2; // [0:1:6]
// Raised: code on top of the plate. Flat: code inlaid, flush with the plate. Recessed: inlay below the plate top
surface = "raised"; // [raised:Raised, flat:Flat inlay, recessed:Recessed inlay]
// Height of the raised code in mm
code_height = 1; // [0.2:0.2:5]
// Thickness of the inlay (flat and recessed) in mm
inlay_depth = 0.6; // [0.2:0.2:5]
// Depth of the recess above the inlay in mm (recessed only)
recess_depth = 0.4; // [0.2:0.2:5]

/* [Plate] */
// Base plate below the code (without a plate, the code is printed on its own; without a code, the plate is always made)
plate = true;
// Thickness of the base plate in mm (raised automatically for magnets)
base_height = 2; // [0.6:0.2:10]
// Corner radius of the plate in mm
corner_radius = 2; // [0:0.5:25]
// Additional plate margin above the code in mm
margin_top = 0; // [0:0.5:200]
// Additional plate margin below the code in mm
margin_bottom = 0; // [0:0.5:200]
// Additional plate margin left of the code in mm
margin_left = 0; // [0:0.5:200]
// Additional plate margin right of the code in mm
margin_right = 0; // [0:0.5:200]
// Round width and height of the plate up to even millimetres; the surplus goes to the extended side
round_plate = true;

/* [Frame] */
// Frame around the plate, as high as the raised code (not with a stand)
frame = false;
// Width of the frame in mm
frame_width = 3; // [1:0.5:20]

/* [Stand] */
// Separate stand with a slot; the plate gets a tab at the bottom that goes into the slot
stand = false;
// Angle of the plate in the stand (90 = upright)
stand_angle = 69; // [45:1:90]
// Depth behind the slot in mm; below the minimum for stability the minimum is used (0 = minimum)
stand_depth = 0; // [0:1:300]
// Extension in front of the slot in mm (at 86 to 90 degrees at least 10 % of the rear depth)
stand_front = 0; // [0:1:100]
// Height of the stand in mm
stand_height = 6; // [2:0.5:30]
// Additional slot width in mm (tolerance)
stand_slot_clearance = 0; // [0:0.05:2]
// Material around the slot (sides and front lip) in mm
stand_slot_border = 2; // [2:0.5:20]

/* [Mounting] */
// Magnets: open pockets in the bottom (glue in after printing) or embedded (the printer pauses to insert them)
magnets = "none"; // [none:None, open:Open pockets, embedded:Embedded]
// Magnet diameter in mm (hole diameter, add your tolerance)
magnet_diameter = 6.3; // [2:0.1:30]
// Magnet height in mm (pocket depth)
magnet_height = 3.3; // [0.5:0.1:30]
// Distance of the magnet centres from the plate corners in mm
magnet_inset = 6; // [1:0.5:100]
// Embedded magnets: one more magnet in the middle of the plate
magnet_center = false;
// Material below and above embedded magnets in mm
magnet_cover = 0.8; // [0.2:0.2:5]
// Hole for hanging, at the top in the middle
hanger_hole = false;
// Diameter of the hanging hole in mm
hanger_diameter = 4; // [1:0.5:30]
// Distance of the hole centre from the top edge in mm
hanger_inset = 6; // [2:0.5:100]

/* [Hidden] */
part = "all";
// Layer grid of the print profile (set by the generator for a pause or colour change)
snap_heights = false;
layer_height = 0.2;
first_layer = 0.2;
// Placeholder: QR code of the project URL (version 4, 33 x 33); the generator passes the real code
qr = "111111101110110101110111001111111100000100011100100101101101000001101110101110001011000001001011101101110101000001000100011001011101101110100010011100000001101011101100000101101000101011000101000001111111101010101010101010101111111000000001000011011101111100000000010101111100010100000111011101101011010011010001101001100111100011010110100000001101110110111110101100011011100111000010110010011001000111111111100000110101101101011111000000100010111011010101010111011101100111111110101101111111110000100011011101011110101101100010110011101010101001011110101010010101001010111011101100101110101010110101110011010001100000110000111100001000010001000011101110100010101001101001100100010101110100000001111000111010000101100111001111110111111000100010111100001110101011010000101001000101111100011010101111100001101010101101111111010000000001100111001110010100011001111111101111111110001100101011110100000101000000010011100100010010101110100100010010000110111111010101110101100000110000001001010010101110100010001001000100000011101100000101001011010001101100001000111111100011000000000100111011010";
// Content type for the icon (link, wifi, vcard, email, phone, sms, whatsapp, telegram, signal, threema, text, location)
icon_type = "link";
// One extruder with colour change: the frame belongs to the plate (below the plate top) and to the code (above)
merge_frame = false;

$fn = 48;
eps = 0.01;
min_floor = 0.6;   // plate material below an inlay or a magnet pocket
wall_min = 1.5;    // material around holes

qr_size = round(sqrt(len(qr)));
n = qr_size;
pitch = size / (n + 2 * quiet_zone);              // module size in mm
hs = size / 2;                                     // half side of the code area (with quiet zone)
fill = (module_style == "dots" ? min(module_size, 90) : module_style == "blocks" ? 100 : module_size) / 100;
round_frac = module_rounding / 100;

// ---------- Parts, plate thickness, inlay and magnets ----------
has_plate = plate || !code;                        // without a code the plate is always made
has_code = code;
raised = surface == "raised" || !has_plate;       // without a plate the code stands on its own
inlay0 = raised ? 0 : inlay_depth;
recess0 = surface == "recessed" ? recess_depth : 0;
cut_depth = inlay0 + recess0;                      // depth of the cavity for flat / recessed
mag_r = magnet_diameter / 2;
// Layer grid of the print profile: with a pause or colour change, these heights are rounded up to whole layers,
// so that PrusaSlicer can place the codes exactly on a layer
function snap_up(z) = !snap_heights ? z : z <= first_layer + 1e-6 ? first_layer :
  first_layer + ceil((z - first_layer) / layer_height - 1e-6) * layer_height;
base_h = !has_plate ? 0 : snap_up(max(base_height,
  magnets == "open" ? magnet_height + min_floor + cut_depth :
  magnets == "embedded" ? snap_up(magnet_cover + magnet_height) + magnet_cover + cut_depth : 0));
inlay = max(0, min(inlay0, base_h - min_floor));
recess = max(0, min(recess0, base_h - min_floor - inlay));
top_h = raised && has_code ? code_height : 0;                 // height of code and frame above the plate

// ---------- Plate extents ----------
icon_mm = size * icon_size / 300;                  // larger side of the icon
icon_strip = icon_mm * 2 + 2;                      // icon with half its size free on both sides, 2 mm to the edge
icon_any = icon && (has_code || !raised);          // icon object, or icon engraved in the plate
user_margin = [["top", margin_top], ["bottom", margin_bottom], ["left", margin_left], ["right", margin_right]];
function border(side) = max(user_margin[search([side], user_margin)[0]][1], icon_any && icon_position == side ? icon_strip : 0);
hanger_r = hanger_diameter / 2;
hanger_in = max(hanger_inset, hanger_r + wall_min);
use_hanger = hanger_hole && has_plate;
x0r = -hs - border("left");
x1r = hs + border("right");
y0r = -hs - border("bottom");
y1r = max(hs + border("top"), use_hanger ? hs + (icon_any && icon_position == "top" ? icon_strip : 0) + 2 + hanger_r + hanger_in : -1e9);
// Round up to even millimetres (as in the FreeCAD macro): the surplus goes to the side with a margin,
// or half to each side if both or none have one
function ceil_even(v) = ceil((v - 1e-6) / 2) * 2;
function surplus(lo, hi, extra) = lo > 0 && hi <= 0 ? [extra, 0] : hi > 0 && lo <= 0 ? [0, extra] : [extra / 2, extra / 2];
ex_w = round_plate ? ceil_even(x1r - x0r) - (x1r - x0r) : 0;
ex_h = round_plate ? ceil_even(y1r - y0r) - (y1r - y0r) : 0;
sx = surplus(border("left"), border("right"), ex_w);
sy = surplus(border("bottom"), max(border("top"), use_hanger ? 1 : 0), ex_h);
x0 = x0r - sx[0];
x1 = x1r + sx[1];
y0c = y0r - sy[0];                                 // bottom edge of the visible plate (without stand tab)
y1 = y1r + sy[1];
use_frame = frame && !stand && has_plate;
use_stand = stand && has_plate;
// Stand: angle, slot and the tab of the plate that goes into the slot
sa = stand_angle;
s_sin = sin(sa); s_cos = cos(sa); s_cot = s_cos / s_sin;
s_floor = min(1, stand_height / 2);
tab = use_stand ? (stand_height - s_floor) / s_sin : 0;
y0 = y0c - tab;
r_plate = min(corner_radius, (x1 - x0) / 2 - eps, (y1 - y0c) / 2 - eps);

// ---------- QR modules ----------
function bit(x, y) = x >= 0 && y >= 0 && x < n && y < n && qr[y * n + x] == "1";
function in_finder(x, y) = (x < 7 && y < 7) || (x >= n - 7 && y < 7) || (x < 7 && y >= n - 7);
function dark(x, y) = bit(x, y) && !in_finder(x, y);
// Lower left corner of module (x, y), y = 0 at the top
function cell(x, y) = [(x - n / 2) * pitch, (n / 2 - 1 - y) * pitch];
function run_h(x, y) = dark(x, y) ? 1 + run_h(x + 1, y) : 0;
function run_v(x, y) = dark(x, y) ? 1 + run_v(x, y + 1) : 0;

module rounded_square(w, r) {
  if (r > 0) offset(r = r) square(w - 2 * r, center = true);
  else square(w, center = true);
}
module rounded_rect(w, h, r) {
  rr = min(r, w / 2 - eps, h / 2 - eps);
  if (rr > 0) offset(r = rr) square([w - 2 * rr, h - 2 * rr], center = true);
  else square([w, h], center = true);
}

// Horizontal runs of touching squares; a tiny inward offset separates areas that touch only at a corner
// (otherwise the outline would pinch to a single point)
module runs_2d() {
  offset(delta = -0.005)
    for (y = [0 : n - 1], x = [0 : n - 1]) if (dark(x, y) && !dark(x - 1, y))
      translate(cell(x, y)) square([run_h(x, y) * pitch, pitch]);
}

// Blocks: rounded inner corners where three of four modules around a grid point are dark
module concave_fillets(r) {
  for (gy = [0 : n], gx = [0 : n]) {
    // modules around grid point (gx, gy): a = upper left, b = upper right, c = lower left, d = lower right
    a = dark(gx - 1, gy - 1); b = dark(gx, gy - 1); c = dark(gx - 1, gy); d = dark(gx, gy);
    if ((a ? 1 : 0) + (b ? 1 : 0) + (c ? 1 : 0) + (d ? 1 : 0) == 3) {
      dir = !a ? [-1, 1] : !b ? [1, 1] : !c ? [-1, -1] : [1, -1];   // towards the light module
      p = cell(gx, gy) + [0, pitch];                                 // the grid point
      // quarter square at the grid point minus a circle, overlapping the dark modules by 0.02 mm
      translate(p) scale(dir) difference() {
        translate([-0.02, -0.02]) square(r + 0.02);
        translate([r, r]) circle(r = r);
      }
    }
  }
}

module modules_2d() {
  if (module_style == "dots") {
    for (y = [0 : n - 1], x = [0 : n - 1]) if (dark(x, y))
      translate(cell(x, y) + [pitch, pitch] / 2) circle(d = pitch * fill);
  } else if (module_style == "capsules_h") {
    w = pitch * fill;
    for (y = [0 : n - 1], x = [0 : n - 1]) if (dark(x, y) && !dark(x - 1, y))
      let(l = run_h(x, y) * pitch) translate(cell(x, y) + [l / 2, pitch / 2]) rounded_rect(l, w, w / 2 * round_frac);
  } else if (module_style == "capsules_v") {
    w = pitch * fill;
    for (y = [0 : n - 1], x = [0 : n - 1]) if (dark(x, y) && !dark(x, y - 1))
      let(l = run_v(x, y) * pitch) translate(cell(x, y) + [pitch / 2, pitch - l / 2]) rounded_rect(w, l, w / 2 * round_frac);
  } else if (module_style == "blocks") {
    r = 0.48 * pitch * round_frac;
    offset(r = r) offset(delta = -r) runs_2d();
    if (r > 0) concave_fillets(r);
  } else if (fill >= 1 && round_frac == 0) {
    runs_2d();
  } else {
    side = pitch * fill;
    for (y = [0 : n - 1], x = [0 : n - 1]) if (dark(x, y))
      translate(cell(x, y) + [pitch, pitch] / 2) rounded_square(side, 0.49 * side * round_frac);
  }
}

// Diagonal bridges where two modules touch only at a corner
bridges_on = diagonal_bridges && (module_style == "blocks" || (module_style == "squares" && fill >= 1));
module bridges_2d() {
  w = min(bridge_width, pitch / 3);
  for (gy = [1 : n - 1], gx = [1 : n - 1]) {
    a = dark(gx - 1, gy - 1); b = dark(gx, gy - 1); c = dark(gx - 1, gy); d = dark(gx, gy);
    if ((a && d && !b && !c) || (b && c && !a && !d))
      translate(cell(gx, gy) + [0, pitch]) rotate(a && d ? -45 : 45) square([pitch, w], center = true);
  }
}

// Finder pattern: square, rounded square (radius = rounding x half the side, as in the FreeCAD macro) or circle
module finder_shape(w, f) {
  if (f >= 0.999) circle(d = w, $fn = 96);
  else rounded_square(w, w * min(0.49, f / 2));
}
module finder_2d(x, y) {
  fb = finder_border / 100; fc = finder_centre / 100;
  translate(cell(x + 3, y + 3) + [pitch, pitch] / 2) {
    difference() { finder_shape(7 * pitch, fb); finder_shape(5 * pitch, fb); }
    finder_shape(3 * pitch, fc);
  }
}

module code_2d() {
  modules_2d();
  if (bridges_on) bridges_2d();
  finder_2d(0, 0);
  finder_2d(n - 7, 0);
  finder_2d(0, n - 7);
}

// ---------- Icon ----------
// Larger side of each icon in mm as imported (SVG viewBox 640 = 169.33 mm)
icon_dims = [["link", 203.2], ["wifi", 203.16], ["vcard", 203.2], ["email", 180.62], ["phone", 180.58], ["sms", 180.64],
  ["whatsapp", 158.04], ["telegram", 174.98], ["signal", 180.66], ["threema", 180.52], ["text", 158.04], ["location", 181.68]];
icon_idx = search([icon_type], icon_dims)[0];
icon_on = icon_any && icon_idx != [];
icon_raw = icon_on ? icon_dims[icon_idx][1] : 1;
icon_off = hs + icon_strip / 2;                    // distance of the icon centre from the code centre
icon_center = icon_position == "top" ? [0, icon_off] : icon_position == "left" ? [-icon_off, 0] :
  icon_position == "right" ? [icon_off, 0] : [0, -icon_off];
module icon_2d() {
  if (icon_on) translate(icon_center) scale(icon_mm / icon_raw) import(str("icons/", icon_type, ".svg"), center = true);
}

// ---------- Plate, frame, holes ----------
// Plate outline; with a stand the bottom corners stay square (they go into the slot)
module plate_2d() {
  translate([(x0 + x1) / 2, (y0 + y1) / 2]) rounded_rect(x1 - x0, y1 - y0, r_plate);
  if (use_stand) translate([(x0 + x1) / 2, (y0 + y0c) / 2 + r_plate / 2]) square([x1 - x0, y0c - y0 + r_plate], center = true);
}
module frame_2d() { difference() { offset(r = frame_width) plate_2d(); plate_2d(); } }

// Magnet positions: corners of the visible plate (and the centre)
mag_w = x1 - x0; mag_h = y1 - y0c;
mag_in = max(mag_r + wall_min, min(magnet_inset, min(mag_w, mag_h) / 2));
use_magnets = has_plate ? magnets : "none";
mag_pos = concat(
  [[x0 + mag_in, y0c + mag_in], [x1 - mag_in, y0c + mag_in], [x0 + mag_in, y1 - mag_in], [x1 - mag_in, y1 - mag_in]],
  use_magnets == "embedded" && magnet_center ? [[(x0 + x1) / 2, (y0c + y1) / 2]] : []);
mag_z0 = use_magnets == "embedded" ? magnet_cover : 0;            // bottom of the magnet chamber
mag_top = snap_up(mag_z0 + magnet_height);                     // top of the magnet chamber (whole layers): pause height
hanger_y = y1 - hanger_in;

module mounting_cuts() {
  if (use_magnets == "open")
    for (p = mag_pos) translate(p) {
      translate([0, 0, -1]) cylinder(r = mag_r, h = magnet_height + 1);
      translate([0, 0, -eps]) cylinder(r1 = mag_r + 0.5, r2 = mag_r, h = 0.5 + eps);   // chamfer at the opening
    }
  if (use_magnets == "embedded")
    for (p = mag_pos) translate([p[0], p[1], mag_z0]) cylinder(r = mag_r, h = mag_top - mag_z0);
  if (use_hanger) translate([0, hanger_y]) {
    translate([0, 0, -1]) cylinder(r = hanger_r, h = base_h + top_h + 2);
    translate([0, 0, -eps]) cylinder(r1 = hanger_r + 0.5, r2 = hanger_r, h = 0.5 + eps);
    translate([0, 0, base_h - 0.5]) cylinder(r1 = hanger_r, r2 = hanger_r + 0.5, h = 0.5 + eps);
  }
}

module plate() {
  if (has_plate) difference() {
    union() {
      linear_extrude(base_h) plate_2d();
      if (use_frame && merge_frame) linear_extrude(base_h) frame_2d();
    }
    if (!raised) translate([0, 0, base_h - recess - inlay]) linear_extrude(inlay + recess + 1) { code_2d(); icon_2d(); }
    mounting_cuts();
  }
}

module code() {
  if (!has_code) { }
  else if (raised) translate([0, 0, base_h]) linear_extrude(code_height) code_2d();
  else translate([0, 0, base_h - recess - inlay]) linear_extrude(inlay) code_2d();
  if (use_frame && merge_frame && raised) translate([0, 0, base_h]) linear_extrude(code_height) frame_2d();
}

module icon_part() {
  if (!has_code) { }
  else if (raised) translate([0, 0, base_h]) linear_extrude(code_height) icon_2d();
  else translate([0, 0, base_h - recess - inlay]) linear_extrude(inlay) icon_2d();
}

module frame_part() {
  if (use_frame && !merge_frame) difference() { linear_extrude(base_h + top_h) frame_2d(); mounting_cuts(); }
}

// ---------- Stand (construction as in the FreeCAD macro) ----------
s_plate_w = x1 - x0;
s_slot_t = base_h + stand_slot_clearance;
s_border = stand_slot_border;
s_fbd = stand_height * s_cot;                                  // depth of the front bevel
s_stc = s_fbd + 2.5;                                           // top centre of the slot
s_origin = max(0, s_stc - (stand_height - s_floor) * s_cot + s_slot_t / (2 * s_sin));
s_blind_min = s_origin + (stand_height - s_floor) * s_cot + 2;
s_ang = min(sa, 69);                                           // stability: at least the 69 degree footprint
s_stab_min = s_stc + max(0, (y1 - y0c) * cos(s_ang) + 0.5 * s_slot_t * sin(s_ang));
s_min_rear = max(20, s_blind_min, s_stab_min);
s_rear = max(s_min_rear, stand_depth);
s_min_front = sa >= 86 ? (s_min_rear - s_stc) * 0.1 : 0;
s_front = max(s_min_front, stand_front);
s_w = s_plate_w + 2 * s_border;
s_depth = s_rear + s_front;
module stand_part() {
  base_y0 = -s_front;
  L = max(s_rear * 3, stand_height * 12, 120);
  c_outer = -s_sin * (base_y0 + 1 / tan(69) - 0.3);            // front plane: -sin(a)*y + cos(a)*z = c_outer
  c_slot_back = c_outer - s_border - s_slot_t;
  slot_y = (s_cos * s_floor - c_slot_back) / s_sin;
  fz = -1;
  fy = (s_cos * fz - c_outer) / s_sin;
  ft = max(s_slot_t, max(0, -s_sin * base_y0 + s_cos * stand_height - c_outer) + 0.25);
  r = min(r_plate, s_w / 2 - eps, s_depth / 2 - eps);
  difference() {
    // block with rounded rear corners
    linear_extrude(stand_height) hull() {
      translate([0, base_y0]) square([s_w, eps]);
      for (x = [r, s_w - r]) translate([x, s_rear - r]) circle(r = max(r, eps));
    }
    translate([s_border, slot_y, s_floor]) rotate([sa, 0, 0]) cube([s_plate_w, L, s_slot_t]);
    translate([-1, fy, fz]) rotate([sa, 0, 0]) cube([s_w + 2, L, ft]);
  }
}

// ---------- Information for the generator page ----------
echo(str("INFO={\"plate\":[", x1 - x0, ",", y1 - y0, "],\"base\":", base_h, ",\"top\":", base_h + top_h,
  ",\"pitch\":", pitch, ",\"tab\":", tab, ",\"pause\":", use_magnets == "embedded" ? mag_top : -1,
  ",\"stand\":", use_stand ? str("[", s_w, ",", s_depth, ",", stand_height, "]") : "null",
  ",\"icon\":", icon_on ? "true" : "false", ",\"has_plate\":", has_plate ? "true" : "false",
  ",\"has_code\":", has_code ? "true" : "false", "}"));

if (part == "plate") plate();
else if (part == "code") code();
else if (part == "icon") icon_part();
else if (part == "frame") frame_part();
else if (part == "stand") { if (use_stand) stand_part(); }
else {
  color("#F2F2F2") plate();
  color("#1A1A1A") { code(); icon_part(); }
  color("#808080") frame_part();
}
