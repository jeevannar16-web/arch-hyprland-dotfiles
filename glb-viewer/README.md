# GLB Viewer

A native Linux GLB/GLTF 2.0 & 1.0 model viewer using Qt + OpenGL. Handles large models, glTF 1.0 legacy files, and Mesa/Intel GPU compatibility.

## Features

- Fullscreen OpenGL viewer with diffuse lighting
- Supports **glTF 2.0** and **glTF 1.0** (legacy) formats
- Base-color textures, per-vertex colors, material colors
- Auto-fix for inverted normals
- Texture downsampling (max 1024px) to prevent RAM exhaustion on large models
- Robust buffer reading with bounds checking
- Mouse controls: drag to rotate, right-drag to pan, scroll to zoom

## Files

| File | Purpose |
|------|---------|
| `glb-viewer.py` | Main Qt/OpenGL viewer |
| `glb_loader.py` | GLB/GLTF 2.0 & 1.0 loader with texture downsampling |
| `glb_render.py` | OpenGL rendering helpers |
| `server.js` / `viewer.html` | Three.js web viewer (optional) |
| `package.json` | Node dependencies for web viewer |

## Usage

```bash
python3 glb-viewer.py <file.glb>
```

Controls:
- **Drag** — rotate
- **Right-drag** — pan
- **Scroll** — zoom
- **R** — reset view
- **ESC** — close

## Requirements

- Python 3.10+
- PySide6
- PyOpenGL
- Pillow
- NumPy
- trimesh

## Install

```bash
pip install PySide6 PyOpenGL Pillow numpy trimesh
```

## Desktop Integration

Default handler for `.glb` files. Falls back to Blender if viewer fails.
