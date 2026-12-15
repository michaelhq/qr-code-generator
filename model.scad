// QR code plate - model of the QR Code Generator (https://github.com/michaelhq/qr-code-generator)
// License: MIT (see LICENSE).
//
// The QR code itself is encoded in the browser (Nayuki QR code generator library) and passed in as
// qr = string of "0" and "1", row by row from the top (qr_size x qr_size modules).
// Parts (part): "plate" = base plate, "code" = QR code modules, "all" = both.
// Surface: raised = code on top of the plate; flat = code as an inlay, flush with the plate top;
// recessed = inlay below the plate top.

/* [Size] */
// Side length of the QR code including the quiet zone, in mm
size = 50; // [15:1:250]
// Quiet zone (light border) around the code, in modules. The standard asks for 4; 2 is usually enough on a plate
quiet_zone = 2; // [0:1:6]
// Additional plate border outside the quiet zone, in mm
margin = 0; // [0:0.5:50]
// Corner radius of the plate in mm
corner_radius = 2; // [0:0.5:25]
// Thickness of the base plate in mm
base_height = 2; // [0.6:0.2:10]

/* [Surface] */
// Raised: code on top of the plate. Flat: code inlaid, flush with the plate. Recessed: inlay below the plate top
surface = "raised"; // [raised:Raised, flat:Flat inlay, recessed:Recessed inlay]
// Height of the raised code in mm
code_height = 1; // [0.2:0.2:5]
// Thickness of the inlay (flat and recessed) in mm
inlay_depth = 0.6; // [0.2:0.2:5]
// Depth of the recess above the inlay in mm (recessed only)
recess_depth = 0.4; // [0.2:0.2:5]

/* [Design] */
// Shape of the modules (finder patterns stay square or rounded)
module_style = "squares"; // [squares:Squares, dots:Dots]
// Module size in percent of the grid. 100 = touching squares (one connected area); dots at most 90
module_size = 100; // [50:5:100]
// Rounding of the corners in percent (squares)
module_rounding = 0; // [0:10:100]
// Shape of the three finder patterns in the corners
finder_style = "square"; // [square:Square, rounded:Rounded]

/* [Hidden] */
part = "all";
// Placeholder: QR code of the project URL (version 4, 33 x 33); the generator passes the real code
qr = "111111101110110101110111001111111100000100011100100101101101000001101110101110001011000001001011101101110101000001000100011001011101101110100010011100000001101011101100000101101000101011000101000001111111101010101010101010101111111000000001000011011101111100000000010101111100010100000111011101101011010011010001101001100111100011010110100000001101110110111110101100011011100111000010110010011001000111111111100000110101101101011111000000100010111011010101010111011101100111111110101101111111110000100011011101011110101101100010110011101010101001011110101010010101001010111011101100101110101010110101110011010001100000110000111100001000010001000011101110100010101001101001100100010101110100000001111000111010000101100111001111110111111000100010111100001110101011010000101001000101111100011010101111100001101010101101111111010000000001100111001110010100011001111111101111111110001100101011110100000101000000010011100100010010101110100100010010000110111111010101110101100000110000001001010010101110100010001001000100000011101100000101001011010001101100001000111111100011000000000100111011010";
qr_size = round(sqrt(len(qr)));
$fn = 48;
eps = 0.01;
min_floor = 0.6;   // plate material below an inlay

n = qr_size;
pitch = size / (n + 2 * quiet_zone);              // module size in mm
plate_side = size + 2 * margin;
fill = (module_style == "dots" ? min(module_size, 90) : module_size) / 100;
inlay = min(inlay_depth, base_height - min_floor);
recess = surface == "recessed" ? min(recess_depth, base_height - min_floor - inlay) : 0;

function bit(x, y) = qr[y * n + x] == "1";
// Finder patterns: 7 x 7 in three corners
function in_finder(x, y) = (x < 7 && y < 7) || (x >= n - 7 && y < 7) || (x < 7 && y >= n - 7);
// Module (x, y) with y = 0 at the top -> lower left corner of the cell, code centred at the origin
function cell(x, y) = [(x - n / 2) * pitch, (n / 2 - 1 - y) * pitch];
// Length of the run of dark modules (outside the finder patterns) starting at (x, y)
function run_len(x, y) = x < n && bit(x, y) && !in_finder(x, y) ? 1 + run_len(x + 1, y) : 0;

// Corner rounding radius for the squares (less than half a module, so no area disappears)
round_r = 0.49 * pitch * fill * module_rounding / 100;

module rounded_square(w, r) {
  if (r > 0) offset(r = r) square(w - 2 * r, center = true);
  else square(w, center = true);
}

module modules_2d() {
  if (module_style == "dots") {
    for (y = [0 : n - 1], x = [0 : n - 1]) if (bit(x, y) && !in_finder(x, y))
      translate(cell(x, y) + [pitch / 2, pitch / 2]) circle(d = pitch * fill);
  } else if (fill < 1) {
    for (y = [0 : n - 1], x = [0 : n - 1]) if (bit(x, y) && !in_finder(x, y))
      translate(cell(x, y) + [pitch / 2, pitch / 2]) rounded_square(pitch * fill, round_r);
  } else {
    // Touching squares: horizontal runs, joined; a tiny inward offset separates areas that touch only
    // at a corner (otherwise the outline would pinch to a single point); then the outer corners are rounded
    offset(r = round_r) offset(delta = -round_r) offset(delta = -0.005)
      for (y = [0 : n - 1], x = [0 : n - 1]) if (bit(x, y) && !in_finder(x, y) && (x == 0 || !bit(x - 1, y) || in_finder(x - 1, y)))
        translate(cell(x, y)) square([run_len(x, y) * pitch, pitch]);
  }
}

module finder_2d(x, y) {
  r_out = finder_style == "rounded" ? 1.5 * pitch : 0;
  r_in = finder_style == "rounded" ? 0.75 * pitch : 0;
  translate(cell(x + 3, y + 3) + [pitch / 2, pitch / 2]) {
    difference() {
      rounded_square(7 * pitch, r_out);
      rounded_square(5 * pitch, r_in);
    }
    rounded_square(3 * pitch, r_in);
  }
}

module code_2d() {
  modules_2d();
  finder_2d(0, 0);
  finder_2d(n - 7, 0);
  finder_2d(0, n - 7);
}

module plate() {
  r = min(corner_radius, plate_side / 2 - eps);
  difference() {
    linear_extrude(base_height) rounded_square(plate_side, r);
    if (surface != "raised")
      translate([0, 0, base_height - recess - inlay]) linear_extrude(inlay + recess + 1) code_2d();
  }
}

module code() {
  if (surface == "raised") translate([0, 0, base_height]) linear_extrude(code_height) code_2d();
  else translate([0, 0, base_height - recess - inlay]) linear_extrude(inlay) code_2d();
}

if (part == "plate") plate();
else if (part == "code") code();
else { color("#F2F2F2") plate(); color("#1A1A1A") code(); }
