# TJ Controller R5 – repaired CAD exports

This package is based on the published R5 OpenSCAD design. It preserves the enclosure envelope, PCB hole pattern, joystick opening, USB opening, switch opening, strap mount, and rear cover geometry, with the following targeted repairs:

1. **M2 insert coupon mismatch fixed:** source coupon now generates 3.6, 3.7, 3.8 and 3.9 mm pilot holes, matching the published R5 README and coupon specification.
2. **Front logo union fixed:** the logo overlaps the front face by 0.05 mm so it is fused to the enclosure mesh instead of merely touching it on a coplanar face.
3. **Fastener guidance corrected:** for 3 mm-deep inserts, nominal M2 x 5 mm rear-cover screws give 2.8 mm engagement through a 2.2 mm cover; nominal M2 x 4 mm PCB screws give 2.4 mm engagement through an assumed 1.6 mm PCB. Confirm actual PCB thickness, screw head geometry, insert seating and insert depth before ordering/assembly. Do not use the previously suggested M2 x 6 mm rear screws with these 3 mm inserts unless the stack-up is changed.

## Files
- `TJ_Controller_Final_REPAIRED.scad` – editable source; `part=0/1/3/4` selects base, cover and coupons.
- `TJ_Enclosure_Base_REPAIRED.stl`
- `TJ_Rear_Cover_REPAIRED.stl`
- `TJ_M2_Insert_Test_Coupon_REPAIRED.stl`
- `TJ_USB_Cutout_Test_Coupon_REPAIRED.stl`

## Digital checks performed
OpenSCAD CLI successfully rendered/exported all four STL files. Trimesh checks report all four meshes watertight and winding-consistent. Base and cover are each one connected mesh; each coupon contains four separate test samples. Units are millimetres.

## Not physically validated
The following still require actual hardware/print verification: heat-set insert fit (coupon first), exact PCB hole pattern and thickness, joystick full-travel clearance, USB-C connector barrel/nut clearance, slide-switch fit, wiring/battery/ESP32 clearance, and final cover fit. The 20.5 mm joystick opening and 9.2 mm USB opening remain design assumptions, not confirmed measurements.
