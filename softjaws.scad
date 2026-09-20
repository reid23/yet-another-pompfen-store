include <params.scad>

// for holding a core in a vice
// @build extras/softjaws.stl
module softjaws(){
  $fn=100;
  difference(){
    translate([-6, 0, 0]) cube([12, 10, 100]);
    cylinder(d=COREDIMS[1], h=100);
  }
}
