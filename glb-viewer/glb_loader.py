#!/usr/bin/env python3
"""Shared glTF 2.0 / glTF 1.0 (GLB) model loader for the GLB viewer + thumbnailer.

Returns a list of "parts", each describing one sub-mesh with its own geometry,
normals, UV coordinates and base-color texture (or factor color):

    {
      'vertices': float32 (N, 3),
      'faces':    uint32   (M, 3),
      'normals':  float32  (N, 3),
      'uv':       float32  (N, 2) or None,
      'image':    PIL.Image or None,   # base color texture
      'color':    (r,g,b) float3 or None,  # base color factor fallback
    }
"""
import os
import io
import struct
import json
import base64

import numpy as np
from PIL import Image

# Downsample textures whose largest side exceeds this to keep the viewer
# bounded on low-RAM machines (e.g. 2048x2048 RGBA costs 16MB; several of
# those can exhaust system RAM before the GPU ever sees them).
MAX_TEX_SIZE = 1024


def _downsample(img):
    if img is None:
        return img
    w, h = img.size
    longest = max(w, h)
    if longest > MAX_TEX_SIZE:
        scale = MAX_TEX_SIZE / float(longest)
        img = img.resize((max(1, int(w * scale)), max(1, int(h * scale))), Image.LANCZOS)
    return img


_COMPONENT_TYPES = {
    5120: np.int8,
    5121: np.uint8,
    5122: np.int16,
    5123: np.uint16,
    5125: np.uint32,
    5126: np.float32,
}
_TYPE_SIZES = {"SCALAR": 1, "VEC2": 2, "VEC3": 3, "VEC4": 4, "MAT4": 16}


def load_model(filepath):
    """Load a glB/gltf into a list of textured parts."""
    try:
        ext = os.path.splitext(filepath)[1].lower()
        is_url = filepath.startswith(("http://", "https://", "file://"))
        if ext in (".glb", ".gltf") and not is_url:
            with open(filepath, "rb") as f:
                head = f.read(12)
            if len(head) == 12:
                magic, version, _ = struct.unpack("<III", head)
                if magic == 0x46546C67:
                    if version == 1:
                        try:
                            parts = _load_gltf1(filepath)
                            if parts:
                                return fix_normals(parts)
                        except Exception:
                            pass  # fall through to trimesh
                    elif version == 2:
                        return fix_normals(_load_gltf2(filepath))
        return fix_normals(_load_gltf2(filepath))
    except Exception as exc:
        if os.environ.get("GLB_DEBUG"):
            raise
        raise ValueError(f"Failed to load {filepath}: {exc}")


def compute_normals(verts, faces):
    normals = np.zeros_like(verts, dtype="f4")
    v = verts[faces]
    n = np.cross(v[:, 1] - v[:, 0], v[:, 2] - v[:, 0])
    for i in range(3):
        np.add.at(normals, faces[:, i], n)
    lens = np.linalg.norm(normals, axis=1, keepdims=True)
    lens[lens == 0] = 1.0
    return (normals / lens).astype("f4")


def fix_normals(parts):
    if not parts:
        return parts
    all_verts = np.vstack([p["vertices"] for p in parts])
    center = (all_verts.min(axis=0) + all_verts.max(axis=0)) / 2.0
    for p in parts:
        verts = p["vertices"]
        normals = p["normals"]
        to_center = center - verts
        facing = np.sum(normals * to_center, axis=1)
        if np.mean(facing) > 0:
            p["normals"] = np.ascontiguousarray(-normals, "f4")
    return parts


def normalize_parts(parts, fit=1.0):
    """Center all parts together and scale to fit `fit`."""
    if not parts:
        return parts
    verts = np.vstack([p["vertices"] for p in parts])
    center = (verts.min(axis=0) + verts.max(axis=0)) / 2.0
    for p in parts:
        p["vertices"] = (p["vertices"] - center).astype("f4")
    max_dim = float(np.abs(np.vstack([p["vertices"] for p in parts])).max())
    scale = (fit / max_dim) if max_dim > 0 else 1.0
    if scale != 1.0:
        for p in parts:
            p["vertices"] = (p["vertices"] * scale).astype("f4")
    return parts


def _load_gltf2(filepath):
    import trimesh

    try:
        m = trimesh.load(filepath)
    except Exception:
        return []
    parts = []
    if isinstance(m, trimesh.Scene):
        for name, geom in m.geometry.items():
            try:
                if not (hasattr(geom, "vertices") and hasattr(geom, "faces") and len(geom.faces)):
                    continue
                tf = None
                try:
                    tf = m.graph.get(name)[0]
                except Exception:
                    tf = None
                v = np.asarray(geom.vertices, dtype="f4")
                if not np.all(np.isfinite(v)) or len(v) < 3:
                    continue
                if tf is not None and not np.allclose(tf, np.eye(4)):
                    v = _apply_matrix(v, tf)
                f = np.asarray(geom.faces, dtype="u4")
                vis = geom.visual
                uv = None
                colors = None
                img = None
                color = None
                uv = getattr(vis, "uv", None)
                if uv is not None:
                    uv = np.asarray(uv, dtype="f4")
                if isinstance(vis, trimesh.visual.ColorVisuals):
                    vc = getattr(vis, "vertex_colors", None)
                    if vc is not None:
                        colors = _norm_colors(np.asarray(vc))
                mat = getattr(vis, "material", None)
                if mat is not None:
                    img = getattr(mat, "baseColorTexture", None)
                    bcf = getattr(mat, "baseColorFactor", None)
                    if img is None and bcf is not None:
                        arr = np.asarray(bcf, dtype="f4").ravel()[:3]
                        if arr.max() > 1.5:
                            arr = arr / 255.0
                        color = tuple(float(x) for x in arr)
                    if color is None:
                        mc = getattr(mat, "main_color", None)
                        if mc is not None and img is None:
                            arr = np.asarray(mc, dtype="f4").ravel()[:3]
                            if arr.size == 0:
                                color = None
                            else:
                                if arr.max() > 1.5:
                                    arr = arr / 255.0
                                color = tuple(float(x) for x in arr)
                if img is not None:
                    try:
                        img = _as_pil_image(img)
                    except Exception:
                        img = None
                parts.append(_mk(v, f, uv, img, color, colors))
            except Exception:
                continue
    elif hasattr(m, "vertices") and hasattr(m, "faces") and len(m.faces):
        try:
            v = np.asarray(m.vertices, dtype="f4")
            if not np.all(np.isfinite(v)) or len(v) < 3:
                return parts
            f = np.asarray(m.faces, dtype="u4")
            uv = getattr(getattr(m, "visual", None), "uv", None)
            if uv is not None:
                uv = np.asarray(uv, dtype="f4")
            color = None
            colors = None
            vis = m.visual
            if isinstance(vis, trimesh.visual.ColorVisuals):
                vc = getattr(vis, "vertex_colors", None)
                if vc is not None:
                    colors = _norm_colors(np.asarray(vc))
            mat = getattr(vis, "material", None)
            img = _as_pil_image(getattr(mat, "baseColorTexture", None)) if mat else None
            if img is None and mat is not None:
                bcf = getattr(mat, "baseColorFactor", None)
                if bcf is not None:
                    arr = np.asarray(bcf, dtype="f4").ravel()[:3]
                    if arr.size and arr.max() > 1.5:
                        arr = arr / 255.0
                    color = tuple(float(x) for x in arr[:3])
            parts.append(_mk(v, f, uv, img, color, colors))
        except Exception:
            pass

    if not parts:
        raise ValueError("No triangle geometry found in file")
    return parts


def _mk(v, f, uv, img, color, colors=None):
    return {
        "vertices": np.ascontiguousarray(v, "f4"),
        "faces": np.ascontiguousarray(f, "u4"),
        "normals": compute_normals(v, f),
        "uv": np.ascontiguousarray(uv, "f4") if uv is not None else None,
        "image": img,
        "color": color,
        "colors": np.ascontiguousarray(colors, "f4") if colors is not None else None,
    }


def _norm_colors(arr):
    if arr is None:
        return None
    arr = np.asarray(arr, dtype="f4")
    if arr.ndim == 1:
        arr = arr.reshape(1, -1)
    if arr.shape[1] == 4:
        arr = arr[:, :3]
    if arr.max() > 1.5:
        arr = arr / 255.0
    return arr.astype("f4")


def _as_pil_image(obj):
    from PIL import Image as _PIL
    if obj is None:
        return None
    try:
        if isinstance(obj, _PIL.Image):
            return _downsample(obj)
        if isinstance(obj, np.ndarray):
            if obj.dtype == np.uint8 and obj.ndim == 1:
                return _downsample(_PIL.open(io.BytesIO(obj.tobytes())))
            arr = obj
            if arr.ndim == 3 and arr.shape[2] == 4:
                img = _PIL.fromarray(arr, "RGBA")
            else:
                img = _PIL.fromarray(arr[:, :, :3], "RGB")
            return _downsample(img)
        if isinstance(obj, (bytes, bytearray)):
            return _downsample(_PIL.open(io.BytesIO(bytes(obj))))
    except Exception:
        return None
    return None


def _load_gltf1(filepath):
    with open(filepath, "rb") as f:
        data = f.read()
    magic, version, total_len = struct.unpack("<III", data[0:12])
    if magic != 0x46546C67 or version != 1:
        raise ValueError("Not a glTF 1.0 GLB")

    content_length, content_format = struct.unpack("<II", data[12:20])
    if content_format != 0:
        raise ValueError("Unsupported GLB content format")

    gltf = json.loads(data[20 : 20 + content_length].decode("utf-8"))
    bin_start = 20 + content_length
    if bin_start % 4 != 0:
        bin_start += 4 - (bin_start % 4)

    buffers = gltf.get("buffers", {}) or {}
    buffer_data = {}
    for name, buf in buffers.items():
        uri = buf.get("uri", "")
        byte_len = buf.get("byteLength", 0)
        if uri.startswith("data:"):
            b64 = uri.split(",", 1)[1]
            if b64.strip():
                buffer_data[name] = np.frombuffer(base64.b64decode(b64)[:byte_len], dtype=np.uint8)
            else:
                buffer_data[name] = np.frombuffer(data[bin_start : bin_start + byte_len], dtype=np.uint8)
        else:
            buffer_data[name] = np.frombuffer(data[bin_start : bin_start + byte_len], dtype=np.uint8)

    buffer_views = gltf.get("bufferViews", {}) or {}
    accessors = gltf.get("accessors", {}) or {}
    meshes = gltf.get("meshes", {}) or {}
    textures = gltf.get("textures", {}) or {}
    images = gltf.get("images", {}) or {}

    def read_accessor(acc):
        comp = _COMPONENT_TYPES.get(acc.get("componentType", 5126), np.float32)
        count = acc.get("count", 0)
        if count <= 0:
            return np.zeros((0, _TYPE_SIZES.get(acc.get("type", "SCALAR"), 1)), dtype=np.float32)
        tsize = _TYPE_SIZES.get(acc.get("type", "SCALAR"), 1)
        dtype = np.dtype(comp)
        elems = count * tsize
        bv = buffer_views.get(acc.get("bufferView"))
        if bv is None:
            raise ValueError("Accessor missing bufferView")
        raw = buffer_data.get(bv.get("buffer"))
        if raw is None:
            raise ValueError("Missing buffer data")
        byte_offset = acc.get("byteOffset", 0) + bv.get("byteOffset", 0)
        n_bytes = elems * dtype.itemsize
        stride = acc.get("byteStride", 0) or bv.get("byteStride", 0) or (dtype.itemsize * tsize)
        if byte_offset + (count - 1) * stride + dtype.itemsize * tsize > len(raw):
            raise ValueError("Accessor reads past end of buffer")
        if stride == dtype.itemsize * tsize:
            arr = np.frombuffer(raw[byte_offset : byte_offset + n_bytes], dtype=dtype).copy()
            if len(arr) < elems:
                raise ValueError("Buffer too small for accessor")
        else:
            arr = np.zeros(elems, dtype=dtype)
            frame = dtype.itemsize * tsize
            for i in range(count):
                off = byte_offset + i * stride
                chunk = raw[off : off + frame]
                if len(chunk) < frame:
                    break
                arr[i * tsize : (i + 1) * tsize] = np.frombuffer(chunk, dtype=dtype)
        return np.ascontiguousarray(arr).reshape(count, tsize)

    def decode_image(image_name):
        img = images.get(image_name)
        if img is None:
            return None
        uri = img.get("uri", "")
        ext = img.get("extensions", {}) or {}
        khr = ext.get("KHR_binary_glTF", {})
        if khr.get("bufferView"):
            bv = buffer_views.get(khr["bufferView"])
            if bv is not None:
                raw = buffer_data.get(bv.get("buffer"))
                if raw is not None:
                    off = bv.get("byteOffset", 0)
                    length = bv.get("byteLength", len(raw) - off)
                    if off + length <= len(raw):
                        try:
                            return _as_pil_image(raw[off : off + length])
                        except Exception:
                            return None
        if uri.startswith("data:"):
            try:
                b64 = uri.split(",", 1)[1]
                return _as_pil_image(base64.b64decode(b64))
            except Exception:
                return None
        return None

    def material_texture(mat):
        """Return (image, color) for a glTF 1 material name."""
        if not mat:
            return None, None
        mat_def = gltf.get("materials", {}).get(mat)
        if mat_def is None:
            return None, None
        values = mat_def.get("values", {}) or {}
        diffuse = values.get("diffuse")
        color = None
        image = None
        if isinstance(diffuse, str) and diffuse in textures:
            tex = textures[diffuse]
            src_name = tex.get("source")
            image = decode_image(src_name) if src_name else None
        elif isinstance(diffuse, (list, tuple)) and len(diffuse) >= 3:
            color = tuple(float(x) for x in diffuse[:3])
        return image, color

    node_matrices = _node_world_matrices(gltf)
    parts = []

    for mname, mesh in meshes.items():
        world = None
        for m, mnames in node_matrices:
            if mname in mnames:
                world = m
                break
        for prim in mesh.get("primitives", []):
            try:
                if prim.get("mode", 4) != 4:
                    continue
                attrs = prim.get("attributes", {})
                pos_name = attrs.get("POSITION")
                if pos_name is None or pos_name not in accessors:
                    continue
                verts = read_accessor(accessors[pos_name]).astype("f4")
                if len(verts) < 3 or not np.all(np.isfinite(verts)):
                    continue
                idx_name = prim.get("indices")
                if idx_name is not None and idx_name in accessors:
                    idx = read_accessor(accessors[idx_name]).reshape(-1).astype("u4")
                else:
                    idx = np.arange(len(verts), dtype="u4")
                faces = idx[: len(idx) // 3 * 3].reshape(-1, 3)
                faces = np.minimum(faces, len(verts) - 1)
                if len(faces) == 0:
                    continue

                uv = None
                if "TEXCOORD_0" in attrs and attrs["TEXCOORD_0"] in accessors:
                    try:
                        uv_raw = read_accessor(accessors[attrs["TEXCOORD_0"]])
                        if len(uv_raw) == len(verts) and uv_raw.shape[1] >= 2:
                            uv = uv_raw[:, :2].astype("f4")
                    except Exception:
                        uv = None

                image, color = material_texture(prim.get("material"))

                if world is not None and not np.allclose(world, np.eye(4)):
                    verts = _apply_matrix(verts, world)

                parts.append(_mk(verts, faces, uv, image, color))
            except Exception as exc:
                if os.environ.get("GLB_DEBUG"):
                    raise
                continue

    return parts


def _apply_matrix(verts, m):
    h = np.column_stack([verts, np.ones(len(verts), dtype="f4")])
    return h.dot(m.T)[:, :3]


def _node_world_matrices(gltf):
    nodes = gltf.get("nodes", {}) or {}
    children_map = {name: (n.get("children", []) or []) for name, n in nodes.items()}

    def node_matrix(n):
        if "matrix" in n:
            return np.array(n["matrix"], dtype="f4").reshape(4, 4).T
        t = np.array(n.get("translation", [0, 0, 0]), dtype="f4")
        r = n.get("rotation", [0, 0, 0, 1])
        s = np.array(n.get("scale", [1, 1, 1]), dtype="f4")
        return _compose_trs(t, r, s)

    result = []
    seen = set()

    def visit(name, parent_m):
        if name in seen:
            return
        seen.add(name)
        n = nodes.get(name, {})
        m = np.dot(parent_m, node_matrix(n))
        result.append((m, list(n.get("meshes", []) or [])))
        for c in children_map.get(name, []):
            visit(c, m)

    scene = gltf.get("scenes", {}) or {}
    scene_name = gltf.get("scene")
    roots = []
    if scene_name is not None and scene_name in scene:
        roots = scene[scene_name].get("nodes", []) or []
    elif scene:
        roots = list(scene.values())[0].get("nodes", []) or []
    if not roots:
        roots = [n for n in nodes if not any(n in v for v in children_map.values())]
    for r in roots:
        visit(r, np.eye(4, dtype="f4"))
    for name in nodes:
        if name not in seen:
            visit(name, np.eye(4, dtype="f4"))
    return result


def _compose_trs(translation, quat, scale):
    x, y, z, w = quat
    n = x * x + y * y + z * z + w * w
    s = 2.0 / n if n > 0 else 0.0
    R = np.zeros((4, 4), dtype="f4")
    R[0, 0] = 1.0 - s * (y * y + z * z)
    R[0, 1] = s * (x * y - z * w)
    R[0, 2] = s * (x * z + y * w)
    R[1, 0] = s * (x * y + z * w)
    R[1, 1] = 1.0 - s * (x * x + z * z)
    R[1, 2] = s * (y * z - x * w)
    R[2, 0] = s * (x * z - y * w)
    R[2, 1] = s * (y * z + x * w)
    R[2, 2] = 1.0 - s * (x * x + y * y)
    R[3, 3] = 1.0
    Sm = np.diag([scale[0], scale[1], scale[2], 1.0]).astype("f4")
    M = np.dot(R, Sm)
    M[:3, 3] = translation
    return M
