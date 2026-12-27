# TJ Bluetooth Joystick Controller

Revision R5 CAD package for the enclosure of a Bluetooth joystick/music controller. It contains the editable OpenSCAD model, exported STL parts, fit-check coupons, the original project notes, and the supplied ZIP archive.

The enclosure is designed around an HW-504 joystick PCB. R5 uses the specified 34 x 26 mm PCB outline, 3 mm mounting holes, and 28 x 21 mm hole-center spacing. The files are design outputs, not proof of physical fit or production readiness.

## Project files

The original archive is preserved at the repository root as `TJ_Controller_Final_CAD_R5.zip`. Its files are extracted, byte-for-byte, into [`TJ_Controller_Final_CAD_R5/`](TJ_Controller_Final_CAD_R5/).

| File | Purpose |
| --- | --- |
| `TJ_Controller_Final.scad` | Editable OpenSCAD source; the part selector is at the bottom of the file. |
| `TJ_Enclosure_Base_R5.stl` | Main enclosure/base, with joystick PCB mounting pillars and rear-cover insert bosses. |
| `TJ_Rear_Cover_R5.stl` | Removable rear cover with M2 screw clearances and counterbores. |
| `M2_Insert_Test_Coupon_R5.stl` | Test coupon for M2 heat-set insert pilot-hole sizes. |
| `USB_Cutout_Test_Coupon_R5.stl` | Test coupon for connector-opening sizes. |
| `README_R5.txt` | Original archive notes, including design intent and fit cautions. |

## Separate repaired package

The separately supplied `TJ_Controller_R5_REPAIRED_PACKAGE.zip` is preserved at the repository root and extracted into [`TJ_Controller_R5_REPAIRED_PACKAGE/`](TJ_Controller_R5_REPAIRED_PACKAGE/). It contains a repaired OpenSCAD source, repaired base and coupon exports, the rear-cover export, and its package notes. The package notes describe digital checks, but those checks have not been independently rerun for this publication; physical fit is still unverified.

## Render and export with OpenSCAD

Install OpenSCAD and open `TJ_Controller_Final_CAD_R5/TJ_Controller_Final.scad`. The source uses millimeters. Set the `part` selector near the end of the file, press **F6** to render, then use **File → Export → Export as STL**. The selector values are:

| `part` | Selection |
| --- | --- |
| `0` | Enclosure base |
| `1` | Rear cover |
| `2` | Assembled preview (base and cover together) |
| `3` | M2 insert test coupon |
| `4` | USB cutout test coupon |

For a command-line export, run from the repository root and use a new output filename so the supplied STL files are not overwritten:

```sh
openscad -D 'part=0' -o /tmp/TJ_Enclosure_Base_R5_check.stl TJ_Controller_Final_CAD_R5/TJ_Controller_Final.scad
openscad -D 'part=1' -o /tmp/TJ_Rear_Cover_R5_check.stl TJ_Controller_Final_CAD_R5/TJ_Controller_Final.scad
```

Change `part` to `3` or `4` to export a coupon. The assembled preview (`part=2`) combines the base and cover and is not a substitute for exporting those parts separately.

## Fit and validation notes

Print and test the insert and USB coupons with the actual hardware before printing the full enclosure. The source notes that the USB and switch openings are provisional; also check joystick travel, wiring, battery, controller-board, and cover clearances. Confirm insert fit and screw lengths against the actual parts.

The supplied notes state that the PCB hole pattern has not been independently checked against a manufacturer drawing. Physical fit and production validation have not been performed for this repository publication, and no OpenSCAD render or geometry validation is claimed here.
