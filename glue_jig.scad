/*[ size properties ]*/

// The material thickness, that the jig should hold. Would recomend an extra ~0.2mm clearance from actual material thickness
material_thickness = 3.2; // [ 1.0 : 20.0 ]

// The height of the wall
wall_height = 5; // [ 1.0 : 20.0 ]

// Wall thickness
wall_thickness = 2.0; // [ 1.0 : 5.0 ]

// The width
width = 15.0; // [ 10.0 : 100.0 ]

// Overlap
overlap = 1; // [ 0 : 4 ]

// Two sided
two_sided = true; // [ true, false ]

// Seperator layer
seperator_layer = 3;

$fn = 100;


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

createBlock();
    
// Written by Anders Lauritsen <ducklord@gmail.com>
//
// To the extent possible under law, the author(s) have dedicated all
// copyright and related and neighboring rights to this software to the
// public domain worldwide. This software is distributed without any
// warranty.
//
// You should have received a copy of the CC0 Public Domain
// Dedication along with this software.
// If not, see <http://creativecommons.org/publicdomain/zero/1.0/>.
