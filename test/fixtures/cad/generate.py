"""Generate original STEP fixtures using CadQuery. All coordinates are mm."""
from pathlib import Path
import argparse
import hashlib
import json
import math
import cadquery as cq

ROOT = Path(__file__).resolve().parent

def box(x, y, z, dx, dy, dz):
    return cq.Solid.makeBox(dx, dy, dz, cq.Vector(x, y, z))

def cylinder(x, y, z, diameter, height):
    return cq.Solid.makeCylinder(diameter/2, height, cq.Vector(x,y,z))

def union(*solids):
    return solids[0].fuse(*solids[1:]).clean()

def compound(*solids):
    return cq.Compound.makeCompound(list(solids))

def wedge(x,y,width,depth,angle):
    # Flat base at z=0, vertical left wall, outward-sloping right wall.
    rise=12
    over=rise*math.tan(math.radians(angle))
    return (cq.Workplane("XZ").polyline([(x,0),(x+width,0),
             (x+width+over,rise),(x,rise)]).close().extrude(depth)
             .val().translate((0,y+depth,0)))

def cases():
    yield ("01_baseline_cube", box(0,0,0,20,20,10), (20,20,10), 1, 4000,
           "Baseline, layer navigation, pause, custom command, recovery, no-op export")
    yield ("02_step_tower", union(box(0,0,0,28,24,4),box(2,2,4,24,20,4),
            box(5,5,8,18,14,4),box(8,8,12,12,8,4)), (28,24,16), 1,
           4*(28*24+24*20+18*14+12*8),
           "Pause placement, Z-offset ranges, recovery and layer transitions")
    yield ("03_arc_annulus", cylinder(15,15,0,30,8).cut(cylinder(15,15,0,14,8)),
           (30,30,8),1,math.pi*(15**2-7**2)*8,
           "Arc fitting, G2/G3, circular hole detection, rendering")
    # Round bores including a below-threshold control and above-threshold examples.
    holes=box(0,0,0,58,24,10)
    for x,d in [(7,3),(18,5),(31,8),(46,12)]:
        holes=holes.cut(cylinder(x,12,0,d,10))
    yield ("04_through_holes",holes,(58,24,10),1,
           58*24*10-math.pi*10*sum((d/2)**2 for d in (3,5,8,12)),
           "Hole detector threshold, multiple diameters, persistence across layers")
    # Capped cavities will appear and disappear in layer scans; open pockets stay open.
    pockets=box(0,0,0,52,24,12)
    for x,z,d,h in [(10,2,8,10),(26,5,10,7),(42,2,8,6)]:
        pockets=pockets.cut(cylinder(x,12,z,d,h))
    yield ("05_blind_and_capped_holes",pockets,(52,24,12),1,
           52*24*12-math.pi*(4**2*10+5**2*7+4**2*6),
           "Insert pause depth, hole birth/death, false positives in infill")
    base=box(0,0,0,36,26,1.2)
    walls=[box(3+i*7,3,1.2,t,20,8.8) for i,t in enumerate((0.45,0.8,1.2,1.6,2.4))]
    yield ("06_variable_thin_walls",union(base,*walls),(36,26,10),1,
           36*26*1.2+sum((0.45,0.8,1.2,1.6,2.4))*20*8.8,
           "Variable line widths, thin-wall handling, flow and strand rendering")
    yield ("07_retraction_islands",compound(cylinder(3,3,0,6,18),
           cylinder(24,3,0,6,18),cylinder(45,23,0,6,18)),(48,26,18),3,
           3*math.pi*3**2*18,
           "Travel, retraction, Z-hop, stringing analysis, multiple objects")
    bridges=[]
    for y,span in [(0,8),(12,16),(24,24)]:
        bridges.append(union(box(0,y,0,4,8,7),box(4+span,y,0,4,8,7),
                      box(0,y,7,span+8,8,2)))
    yield ("08_bridge_spans",compound(*bridges),(32,32,9),3,
           sum(2*4*8*7+(s+8)*8*2 for s in (8,16,24)),
           "Bridge classification, cooling, span and sag analysis")
    angles=(30,45,60)
    yield ("09_overhang_angles",compound(*(wedge(0,i*12,8,8,a) for i,a in enumerate(angles))),
           (8+12*math.tan(math.radians(60)),32,12),3,
           sum((8*12+0.5*12**2*math.tan(math.radians(a)))*8 for a in angles),
           "Overhang severity and support analysis; angles measured from vertical")
    ramp=(cq.Workplane("XZ").polyline([(0,0),(40,0),(40,4),(0,16)])
          .close().extrude(20).val().translate((0,20,0)))
    yield ("10_sloped_roof",ramp,(40,20,16),1,40*20*(16+4)/2,
           "Adaptive layer height, variable contour widths, layer-height inference")
    asym=union(box(0,0,0,36,10,8),box(0,10,0,12,18,8),
               box(29,10,0,7,5,8)).cut(cylinder(6,20,0,6,8))
    yield ("11_asymmetric_edit_key",asym,(36,28,8),1,
           (36*10+12*18+7*5)*8-math.pi*3**2*8,
           "XY translation, pivot/rotation, scaling, mirror, edit undo and comparison")
    yield ("12_multifilament_parts",compound(box(0,0,0,14,14,8),
           cylinder(26,7,0,14,12),box(40,0,0,8,14,16)),(48,14,16),3,
           14*14*8+math.pi*7**2*12+8*14*16,
           "Filament-specific colors and tool/nozzle changes; assign three bodies manually")
    plate=box(0,0,0,85,45,2.4).cut(cylinder(10,10,0,6,2.4)).cut(cylinder(75,35,0,6,2.4))
    yield ("13_warp_plate",plate,(85,45,2.4),1,
           85*45*2.4-2*math.pi*3**2*2.4,
           "Long extrusion, flow, first-layer coverage, thermal and warp prediction")
    vase=cq.Solid.makeCone(12,17,24)
    yield ("14_vase_frustum",vase,(34,34,24),1,
           math.pi*24/3*(12**2+12*17+17**2),
           "Spiral-vase mode, continuous Z, layer-boundary edge cases")
    islands=[box(i*9,j*9,0,4,4,4) for i in range(6) for j in range(6)]
    yield ("15_many_objects",compound(*islands),(49,49,4),36,36*4**3,
           "High travel-to-extrusion ratio, parser/rendering load, repeated contours")
    # Cantilever whose entire outer area is unsupported; print with supports enabled.
    yield ("16_support_cantilever",union(box(0,0,0,8,12,14),box(0,0,14,30,12,3)),
           (30,12,17),1,8*12*14+30*12*3,
           "Support/interface layers, supported vs unsupported overhang analysis")

def check(path, expected_dims, expected_solids, expected_volume):
    imported=cq.importers.importStep(str(path))
    solids=imported.solids().vals()
    if len(solids)!=expected_solids:
        raise ValueError(f"{path.name}: {len(solids)} solids != {expected_solids}")
    if not all(s.isValid() and s.Volume()>0 for s in solids):
        raise ValueError(f"{path.name}: invalid or nonpositive solid")
    shape=compound(*solids)
    bb=shape.BoundingBox()
    dims=[bb.xlen,bb.ylen,bb.zlen]
    vol=sum(s.Volume() for s in solids)
    if not all(math.isclose(a,b,abs_tol=1e-5) for a,b in zip(dims,expected_dims)):
        raise ValueError(f"{path.name}: dimensions {dims} != {expected_dims}")
    if not math.isclose(vol,expected_volume,rel_tol=1e-7,abs_tol=1e-5):
        raise ValueError(f"{path.name}: volume {vol} != {expected_volume}")
    if abs(bb.zmin)>1e-5:
        raise ValueError(f"{path.name}: not on Z=0")
    return {"measured_bbox_mm":[round(x,6) for x in dims],
            "measured_solid_count":len(solids),"measured_volume_mm3":round(vol,6),
            "z_min_mm":round(bb.zmin,6),"sha256":hashlib.sha256(path.read_bytes()).hexdigest(),
            "valid":True}

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--verify-only",action="store_true",help="Validate existing STEP files without overwriting")
    args=ap.parse_args()
    out=ROOT/"models"
    out.mkdir(exist_ok=True)
    manifest=[]
    for name,shape,dims,count,volume,purpose in cases():
        path=out/(name+".step")
        if not args.verify_only:
            cq.exporters.export(shape,str(path),exportType="STEP")
        result=check(path,dims,count,volume)
        manifest.append({"file":"models/"+path.name,"purpose":purpose,
                          "expected_bbox_mm":[round(x,6) for x in dims],
                          "expected_solid_count":count,"expected_volume_mm3":round(volume,6),
                          **result})
        print(f"PASS {path.name}: {count} solid(s), {result['measured_bbox_mm']} mm, {result['measured_volume_mm3']} mm³")
    if not args.verify_only:
        (ROOT/"manifest.json").write_text(json.dumps({"units":"mm","cadquery_version":cq.__version__,
            "fixture_count":len(manifest),"fixtures":manifest},indent=2)+"\n")
    print(f"Validated {len(manifest)} fixtures.")
if __name__=="__main__":
    main()
