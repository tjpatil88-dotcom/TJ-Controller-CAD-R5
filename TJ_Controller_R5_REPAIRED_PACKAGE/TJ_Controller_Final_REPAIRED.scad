// TJ Bluetooth Music Controller enclosure - repaired R5
// Units: mm. Based on the published R5 source.
// Repairs in this file:
// 1) M2 insert coupon now matches the published R5 STL/README: 3.6/3.7/3.8/3.9 mm.
// 2) Fastener guidance corrected for 3 mm inserts and stated cover/PCB stack-ups.
//    Rear cover: M2 x 5 mm nominal (2.2 mm cover -> 2.8 mm insertion).
//    PCB: M2 x 4 mm nominal (assumed 1.6 mm PCB -> 2.4 mm insertion).
//    Verify actual head style, PCB thickness and insert depth before assembly.
// This is a digital CAD repair, not physical fit validation.

$fn = 96;
BODY_X = 42; BODY_Y = 42; BODY_Z = 40;
WALL = 2.0; FRONT_T = 2.4; CORNER_R = 4.0;
STICK_HOLE_D = 20.5;
STICK_X = BODY_X/2; STICK_Y = BODY_Y/2;
LOGO_SIZE = 7.0; LOGO_H = 0.8; LOGO_Y = 6.0;
USB_BARREL_D = 9.2; USB_Y = 12.0; USB_Z = 34.0;
SW_OPEN_Y = 8.0; SW_OPEN_Z = 4.2; SW_Y = 29.0; SW_Z = 34.0;
MOUNT_PROJ = 6.0; MOUNT_Y = 18.0; MOUNT_Z = 22.0;
MOUNT_CENTRE_Y = BODY_Y/2; MOUNT_CENTRE_Z = 27.0;
STRAP_SLOT_LENGTH = 16.2; STRAP_SLOT_WIDTH = 4.0;
STRAP_SLOT_CENTRES_Y = [17.0,25.0];
COVER_T = 2.2; COVER_X = 48.0; COVER_Y = 48.0; COVER_R = 5.0;
INSERT_OD = 3.7; INSERT_LENGTH = 3.0; BOSS_OD = 6.4;
BOSS_CENTRES = [[4.5,4.5],[37.5,4.5],[4.5,37.5],[37.5,37.5]];
SCREW_CLEAR_D = 2.2; SCREW_HEAD_RECESS_D = 4.3; SCREW_HEAD_RECESS_DEPTH = 1.35;
PCB_PLANE_Z = 30.5; PCB_X = 34.0; PCB_Y = 26.0; PCB_HOLE_D = 3.0;
PCB_HOLE_SPAN_X = 28.0; PCB_HOLE_SPAN_Y = 21.0;
PCB_CENTRE_X = BODY_X/2; PCB_CENTRE_Y = BODY_Y/2;
PCB_POST_OD = 6.4; PCB_INSERT_PILOT_D = INSERT_OD;
PCB_POST_BOTTOM_Z = FRONT_T; PCB_POST_TOP_Z = PCB_PLANE_Z;
PCB_HOLE_CENTRES = [
 [PCB_CENTRE_X-PCB_HOLE_SPAN_X/2, PCB_CENTRE_Y-PCB_HOLE_SPAN_Y/2],
 [PCB_CENTRE_X+PCB_HOLE_SPAN_X/2, PCB_CENTRE_Y-PCB_HOLE_SPAN_Y/2],
 [PCB_CENTRE_X-PCB_HOLE_SPAN_X/2, PCB_CENTRE_Y+PCB_HOLE_SPAN_Y/2],
 [PCB_CENTRE_X+PCB_HOLE_SPAN_X/2, PCB_CENTRE_Y+PCB_HOLE_SPAN_Y/2]
];

module rounded_prism(x,y,z,r) {
    linear_extrude(height=z) offset(r=r) square([x-2*r,y-2*r],center=true);
}
module rounded_slot_along_x(len_z,width_y,x_start,x_depth,y_c,z_c) {
    hull() {
        translate([x_start+x_depth/2,y_c,z_c-(len_z-width_y)/2]) rotate([0,90,0]) cylinder(d=width_y,h=x_depth,center=true);
        translate([x_start+x_depth/2,y_c,z_c+(len_z-width_y)/2]) rotate([0,90,0]) cylinder(d=width_y,h=x_depth,center=true);
    }
}
module rear_ledge() {
    translate([BODY_X/2,BODY_Y/2,BODY_Z-1.2]) difference() {
        rounded_prism(BODY_X-2*WALL,BODY_Y-2*WALL,1.2,CORNER_R-1.0);
        translate([0,0,-0.05]) rounded_prism(BODY_X-2*WALL-2.0,BODY_Y-2*WALL-2.0,1.3,CORNER_R-2.0);
    }
}
module pcb_mount_posts() {
    for (p=PCB_HOLE_CENTRES) difference() {
        translate([p[0],p[1],(PCB_POST_BOTTOM_Z+PCB_POST_TOP_Z)/2]) cylinder(d=PCB_POST_OD,h=PCB_POST_TOP_Z-PCB_POST_BOTTOM_Z,center=true);
        translate([p[0],p[1],PCB_POST_TOP_Z-INSERT_LENGTH]) cylinder(d=PCB_INSERT_PILOT_D,h=INSERT_LENGTH+0.05);
    }
}
module insert_bosses() {
    for (p=BOSS_CENTRES) translate([p[0],p[1],BODY_Z-INSERT_LENGTH]) cylinder(d=BOSS_OD,h=INSERT_LENGTH);
}
module enclosure_base() {
    difference() {
        union() {
            difference() {
                union() {
                    translate([BODY_X/2,BODY_Y/2,0]) rounded_prism(BODY_X,BODY_Y,BODY_Z,CORNER_R);
                    translate([BODY_X+MOUNT_PROJ/2,MOUNT_CENTRE_Y,MOUNT_CENTRE_Z]) cube([MOUNT_PROJ,MOUNT_Y,MOUNT_Z],center=true);
                }
                translate([BODY_X/2,BODY_Y/2,FRONT_T]) rounded_prism(BODY_X-2*WALL,BODY_Y-2*WALL,BODY_Z-FRONT_T+0.2,CORNER_R-1.0);
                translate([STICK_X,STICK_Y,-0.2]) cylinder(d=STICK_HOLE_D,h=FRONT_T+0.4);
                translate([WALL/2,USB_Y,USB_Z]) rotate([0,90,0]) cylinder(d=USB_BARREL_D,h=WALL+0.5,center=true);
                translate([WALL/2,SW_Y,SW_Z]) cube([WALL+0.5,SW_OPEN_Y,SW_OPEN_Z],center=true);
                for (yy=STRAP_SLOT_CENTRES_Y) rounded_slot_along_x(STRAP_SLOT_LENGTH,STRAP_SLOT_WIDTH,BODY_X-0.1,MOUNT_PROJ+0.2,yy,MOUNT_CENTRE_Z);
            }
            insert_bosses();
            rear_ledge();
            pcb_mount_posts();
            translate([BODY_X/2,LOGO_Y,-LOGO_H+0.05]) linear_extrude(height=LOGO_H) text("TJ",size=LOGO_SIZE,font="Liberation Sans:style=Bold",halign="center",valign="center",spacing=1.05);
        }
        for (p=BOSS_CENTRES) translate([p[0],p[1],BODY_Z-INSERT_LENGTH-0.05]) cylinder(d=INSERT_OD,h=INSERT_LENGTH+0.1);
    }
}
module rear_cover() {
    difference() {
        translate([BODY_X/2,BODY_Y/2,0]) rounded_prism(COVER_X,COVER_Y,COVER_T,COVER_R);
        for (p=BOSS_CENTRES) {
            translate([p[0],p[1],-0.1]) cylinder(d=SCREW_CLEAR_D,h=COVER_T+0.2);
            translate([p[0],p[1],COVER_T-SCREW_HEAD_RECESS_DEPTH]) cylinder(d=SCREW_HEAD_RECESS_D,h=SCREW_HEAD_RECESS_DEPTH+0.2);
        }
    }
}
module insert_test_coupon() {
    // Matches the published R5 coupon: 3.6 / 3.7 / 3.8 / 3.9 mm.
    for (i=[0:3]) translate([i*9.0,0,0]) difference() {
        cylinder(d=7.0,h=7.0);
        translate([0,0,-0.1]) cylinder(d=3.6+i*0.1,h=7.2);
    }
}
module usb_test_coupon() {
    for (i=[0:3]) translate([i*14,0,0]) difference() {
        cube([12,12,3]);
        translate([6,6,-0.1]) cylinder(d=8.8+i*0.2,h=3.2);
    }
}
// part selector: 0=base, 1=rear cover, 2=assembled preview, 3=insert coupon, 4=USB coupon
part=0;
if (part==0) enclosure_base();
if (part==1) rear_cover();
if (part==2) { enclosure_base(); translate([0,0,BODY_Z]) rear_cover(); }
if (part==3) insert_test_coupon();
if (part==4) usb_test_coupon();
