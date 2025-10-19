// Written by Anders Lauritsen <ducklord@gmail.com>

/*[ size properties ]*/

// The material thickness, that the jig should hold. Would recomend an extra ~0.1mm clearance from actual material thickness
material_thickness = 3.1;

// The height of the walls holding your plates.
wall_height = 6;

// The width that is supported.
width = 16.0;

// The thickness of the Walls.
wall_thickness = 2.0;

// Thickness of the seperation layer.
seperator_layer = 4;

// Two sided
two_sided = true;

// How much overlap between the two holder, gives a bit of strenth.
overlap = 0.5;

module createSide(height) {
    translate([0, -overlap, 0]) {
        cube([wall_thickness, width, height]);
        translate([wall_thickness, 0, wall_height])
            cube([material_thickness, width, seperator_layer]);
        translate([material_thickness + wall_thickness, 0, 0])
            cube([wall_thickness, width, height]);
    }
}

module createBlock() {
    ix = material_thickness + wall_thickness * 2;
    
    height = wall_height + seperator_layer + (two_sided ? wall_height : 0);
    
    intersection() {
        union() {
            createSide(height);
            rotate(90, [0, 0, 1])
                translate([-(wall_thickness * 2 + material_thickness), 0, 0])
                    createSide(height);
            rotate(90, [0, 0, 1])
                translate([0, 0, wall_height])
                    cube([width - overlap, width - overlap, seperator_layer]);
        }
        polyhedron(
               points=[
                   [ix,-ix,0],
                   [-width + overlap,-ix,0],
                   [ix,width-overlap,0],
                   [ix,-ix,height],
                   [-width + overlap, -ix, height],
                   [ix,width-overlap,height]
               ],
               faces=[
                   [0,1,2,3],
                   [2,1,4,5],
                   [0,3,5,4],
                   [0,4,1],
                   [3,2,5]
               ]
           );
    }
}

rotate(-90, [1, 0, 0])
    rotate(-45, [0, 0, 1])
        createBlock();
    
