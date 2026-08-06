#!/usr/bin/env python3
"""Shared rendering helpers for the GLB viewer and thumbnailer.

Draws a list of textured parts using fixed-function OpenGL with simple
diffuse lighting. Supports base-color textures, per-vertex colors,
and uniform material colors.
"""
import os

# The OpenGL_accelerate Cython wrappers crash on this host (Py 3.14 + PySide6
# + Mesa 26) during glTexImage2D. Tell PyOpenGL to keep the package importable
# but never use its optimized (crash-prone) wrappers, falling back to the
# stable pure-Python path. Must be set before `from OpenGL import GL`.
os.environ.setdefault("PYOPENGL_USE_ACCELERATE", "0")

import numpy as np  # noqa: E402

import OpenGL._configflags  # noqa: E402
OpenGL._configflags.USE_ACCELERATE = False
# Also set the package-level alias read by some PyOpenGL sub-modules.
import OpenGL  # noqa: E402
OpenGL.USE_ACCELERATE = False

_DEFAULT_COLOR = (0.62, 0.72, 0.90)

# Safe per-draw index count. Mesa's client-side-array path (compatibility
# profile) crashes on this host when a single glDrawElements call references
# more than GL_MAX_ELEMENTS_INDICES indices (3000 on this Intel MTL driver).
def _cluster_max_elements():
    try:
        from OpenGL import GL
        return int(GL.glGetIntegerv(GL.GL_MAX_ELEMENTS_INDICES))
    except Exception:
        return 3000


def setup_lighting():
    """Configure OpenGL lighting state (call once after GL init)."""
    from OpenGL import GL

    GL.glEnable(GL.GL_DEPTH_TEST)
    GL.glEnable(GL.GL_NORMALIZE)
    GL.glDisable(GL.GL_CULL_FACE)
    GL.glEnable(GL.GL_LIGHTING)
    GL.glEnable(GL.GL_LIGHT0)
    GL.glLightfv(GL.GL_LIGHT0, GL.GL_AMBIENT, [0.42, 0.42, 0.48, 1.0])
    GL.glLightfv(GL.GL_LIGHT0, GL.GL_DIFFUSE, [0.92, 0.92, 0.95, 1.0])
    GL.glLightfv(GL.GL_LIGHT0, GL.GL_SPECULAR, [0.35, 0.35, 0.35, 1.0])
    GL.glLightfv(GL.GL_LIGHT0, GL.GL_POSITION, [0.6, 0.9, 1.5, 0.0])

    GL.glEnable(GL.GL_LIGHT1)
    GL.glLightfv(GL.GL_LIGHT1, GL.GL_AMBIENT, [0.0, 0.0, 0.0, 1.0])
    GL.glLightfv(GL.GL_LIGHT1, GL.GL_DIFFUSE, [0.30, 0.30, 0.32, 1.0])
    GL.glLightfv(GL.GL_LIGHT1, GL.GL_POSITION, [-1.0, 0.6, -0.8, 0.0])

    GL.glLightModelfv(GL.GL_LIGHT_MODEL_TWO_SIDE, GL.GL_TRUE)
    GL.glShadeModel(GL.GL_SMOOTH)

    GL.glEnable(GL.GL_COLOR_MATERIAL)
    GL.glColorMaterial(GL.GL_FRONT_AND_BACK, GL.GL_AMBIENT_AND_DIFFUSE)
    GL.glMaterialfv(GL.GL_FRONT_AND_BACK, GL.GL_SPECULAR, [0.35, 0.35, 0.35, 1.0])
    GL.glMaterialf(GL.GL_FRONT_AND_BACK, GL.GL_SHININESS, 48.0)
    GL.glDisable(GL.GL_TEXTURE_2D)


def texture_from_image(img):
    from OpenGL import GL
    from PIL import Image as _PIL

    tex = GL.glGenTextures(1)
    GL.glBindTexture(GL.GL_TEXTURE_2D, tex)

    # Force RGBA and POT (power-of-two) dimensions to avoid Mesa 26.1.5
    # glTexImage2D crash on Intel MTL (non-POT or RGB internal format).
    if img.mode not in ("RGB", "RGBA"):
        img = img.convert("RGBA")
    elif img.mode == "RGB":
        img = img.convert("RGBA")
    img = img.transpose(_PIL.FLIP_TOP_BOTTOM)

    w, h = img.size
    # Round up to POT
    pot_w = 1 << (w - 1).bit_length()
    pot_h = 1 << (h - 1).bit_length()
    if pot_w != w or pot_h != h:
        img = img.resize((pot_w, pot_h), _PIL.LANCZOS)
        w, h = pot_w, pot_h

    data = img.tobytes()

    GL.glTexParameteri(GL.GL_TEXTURE_2D, GL.GL_TEXTURE_MIN_FILTER, GL.GL_LINEAR)
    GL.glTexParameteri(GL.GL_TEXTURE_2D, GL.GL_TEXTURE_MAG_FILTER, GL.GL_LINEAR)
    GL.glTexParameteri(GL.GL_TEXTURE_2D, GL.GL_TEXTURE_WRAP_S, GL.GL_CLAMP_TO_EDGE)
    GL.glTexParameteri(GL.GL_TEXTURE_2D, GL.GL_TEXTURE_WRAP_T, GL.GL_CLAMP_TO_EDGE)

    # Use immutable storage + subimage upload (stable path on Mesa)
    GL.glTexStorage2D(GL.GL_TEXTURE_2D, 1, GL.GL_RGBA8, w, h)
    GL.glTexSubImage2D(GL.GL_TEXTURE_2D, 0, 0, 0, w, h, GL.GL_RGBA, GL.GL_UNSIGNED_BYTE, data)

    GL.glBindTexture(GL.GL_TEXTURE_2D, 0)
    return tex


def draw_part(part, tex_cache=None):
    """Render a single part with client-side vertex arrays."""
    from OpenGL import GL

    verts = part["vertices"]
    normals = part["normals"]
    faces = part["faces"]
    uv = part.get("uv")
    colors = part.get("colors")
    image = part.get("image")

    _MAX_IDX = _cluster_max_elements()
    GL.glEnableClientState(GL.GL_VERTEX_ARRAY)
    GL.glEnableClientState(GL.GL_NORMAL_ARRAY)
    GL.glVertexPointer(3, GL.GL_FLOAT, 0, verts)
    GL.glNormalPointer(GL.GL_FLOAT, 0, normals)

    use_tex = image is not None and uv is not None and len(uv) == len(verts)
    if use_tex:
        key = id(image)
        tex = tex_cache.get(key) if tex_cache is not None else None
        if tex is None:
            tex = texture_from_image(image)
            if tex_cache is not None:
                tex_cache[key] = tex
        GL.glEnable(GL.GL_TEXTURE_2D)
        GL.glBindTexture(GL.GL_TEXTURE_2D, tex)
        GL.glEnableClientState(GL.GL_TEXTURE_COORD_ARRAY)
        GL.glTexCoordPointer(2, GL.GL_FLOAT, 0, uv)
        GL.glColor3f(1.0, 1.0, 1.0)
    else:
        GL.glBindTexture(GL.GL_TEXTURE_2D, 0)
        GL.glDisable(GL.GL_TEXTURE_2D)
        if colors is not None and len(colors) == len(verts):
            GL.glDisable(GL.GL_TEXTURE_2D)
            GL.glEnableClientState(GL.GL_COLOR_ARRAY)
            GL.glColorPointer(3, GL.GL_FLOAT, 0, colors)
        else:
            col = part.get("color") or _DEFAULT_COLOR
            GL.glColor3f(*col)

    n_idx = len(faces) * 3
    step = _MAX_IDX
    if step <= 0:
        step = 3000
    if n_idx <= step:
        GL.glDrawElements(GL.GL_TRIANGLES, n_idx, GL.GL_UNSIGNED_INT, faces)
    else:
        flat = faces.reshape(-1)
        for start in range(0, n_idx, step):
            GL.glDrawElements(GL.GL_TRIANGLES, min(step, n_idx - start),
                              GL.GL_UNSIGNED_INT, flat[start:])

    if use_tex:
        GL.glDisableClientState(GL.GL_TEXTURE_COORD_ARRAY)
        GL.glBindTexture(GL.GL_TEXTURE_2D, 0)
        GL.glDisable(GL.GL_TEXTURE_2D)
    if colors is not None and len(colors) == len(verts) and not use_tex:
        GL.glDisableClientState(GL.GL_COLOR_ARRAY)

    GL.glDisableClientState(GL.GL_VERTEX_ARRAY)
    GL.glDisableClientState(GL.GL_NORMAL_ARRAY)


def draw_parts(parts, tex_cache=None):
    if not parts:
        return
    if tex_cache is None:
        tex_cache = {}
    for part in parts:
        try:
            draw_part(part, tex_cache)
        except Exception as exc:
            import sys
            print(f"skip part: {exc}", file=sys.stderr)
