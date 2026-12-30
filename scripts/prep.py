import trimesh
import numpy as np
from copy import deepcopy
from pathlib import Path
import xml.etree.ElementTree as ET

root = Path(__file__).resolve().parent.parent
repo = root / "source/openarm_description-main"

src = repo / "assets/robot/openarm_v1.0/urdf/example/v1.urdf"
out = root / "urdf/openarm_v1.urdf"

tree = ET.parse(src)
robot = tree.getroot()

for joint in robot.findall("joint"):
    if joint.get("type") == "prismatic":
        joint.set("type", "fixed")

        for tag in ["axis", "limit", "mimic", "dynamics"]:
            element = joint.find(tag)
            if element is not None:
                joint.remove(element)

for mesh in robot.iter("mesh"):
    filename = mesh.get("filename")

    if filename.startswith("package://openarm_description/"):
        relative = filename.replace(
            "package://openarm_description/", "", 1
        )

        path = repo / relative

        if not path.is_file():
            raise FileNotFoundError(path)

        mesh.set("filename", path.as_posix())


# Fix negative mesh scales
mesh_dir = root / "urdf/meshes"
mesh_dir.mkdir(parents=True, exist_ok=True)

# Use collision geometry for reflected visual meshes
for link in robot.findall("link"):
    visuals = link.findall("visual")

    has_negative = any(
        float(s) < 0
        for visual in visuals
        for mesh in visual.iter("mesh")
        for s in mesh.get("scale", "1 1 1").split()
    )

    if has_negative:
        collisions = link.findall("collision")

        if not collisions:
            raise ValueError(link.get("name"))

        for visual in visuals:
            link.remove(visual)

        for collision in collisions:
            visual = deepcopy(collision)
            visual.tag = "visual"
            link.append(visual)

# Reflect meshes with negative scales
for i, mesh in enumerate(robot.iter("mesh")):
    scale = np.array([
        float(s)
        for s in mesh.get("scale", "1 1 1").split()
    ])

    if np.any(scale < 0):
        filename = mesh.get("filename")
        model = trimesh.load_mesh(filename)

        transform = np.eye(4)
        transform[:3, :3] = np.diag(np.sign(scale))

        model.apply_transform(transform)

        new_path = mesh_dir / f"reflected_{i}.stl"
        model.export(str(new_path))

        mesh.set("filename", new_path.as_posix())

        mesh.set(
            "scale",
            " ".join(str(abs(s)) for s in scale)
        )


movable = [
    j.get("name") for j in robot.findall("joint")
    if j.get("type") != "fixed"
]

assert len(movable) == 14, movable

out.parent.mkdir(exist_ok=True)
ET.indent(tree)
tree.write(out, encoding="utf-8", xml_declaration=True)

print("URDF created:", out)
print("Number of movable joints:", len(movable))
print("Movable joints:", movable)
