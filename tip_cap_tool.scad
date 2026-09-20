include <BOSL2/std.scad>
include <params.scad>

// a cap to put over the tip of the core & heat shrink before
// inserting the noodle. makes sure that the glue doesn't get between
// the heat shrink and the core.
// @build extras/tip_cap_tool.stl
module tip_cap_tool(){
    tube(
         id=COREDIMS[1]+CLEARANCE+2*HEAT_SHRINK_THICKNESS,
	 od=no_cone_od,
	 h=cone_depth+extra_tube_height,
	 ichamfer1=0.5,
	 anchor=TOP
    );
    id = COREDIMS[1]+CLEARANCE+2*HEAT_SHRINK_THICKNESS;
    difference(){
      zcyl(d=id+2, h=20, chamfer2=3, anchor=BOTTOM);
      zcyl(d=id, h=18, chamfer2=3, anchor=BOTTOM);
    }
  
}

tip_cap_tool();
