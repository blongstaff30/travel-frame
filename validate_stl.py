import collections
import glob
import os
import re

root = r"C:/Users/ocelo/AppData/Local/hermes/cache/scratch/gift_frame_v1"
for path in sorted(glob.glob(os.path.join(root, "*.stl"))):
    text = open(path, encoding="ascii").read()
    verts = [tuple(round(float(c), 4) for c in m)
             for m in re.findall(r"vertex\s+([-\d.eE+]+)\s+([-\d.eE+]+)\s+([-\d.eE+]+)", text)]
    assert len(verts) % 3 == 0, (path, len(verts))
    edges = collections.Counter()
    for i in range(0, len(verts), 3):
        tri = verts[i:i+3]
        for a, b in ((tri[0], tri[1]), (tri[1], tri[2]), (tri[2], tri[0])):
            edges[tuple(sorted((a, b)))] += 1
    bounds = [(min(v[k] for v in verts), max(v[k] for v in verts)) for k in range(3)]
    dims = [round(hi-lo, 2) for lo, hi in bounds]
    boundary = sum(count == 1 for count in edges.values())
    nonmanifold = sum(count > 2 for count in edges.values())
    print(f"{os.path.basename(path)}: facets={len(verts)//3}, bounds={dims} mm, boundary_edges={boundary}, nonmanifold_edges={nonmanifold}, bytes={os.path.getsize(path)}")
