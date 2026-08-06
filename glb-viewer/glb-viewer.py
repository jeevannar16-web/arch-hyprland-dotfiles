#!/usr/bin/env python3
"""Native fullscreen GLB/GLTF viewer using Qt + OpenGL.

Supports glTF 2.0 and legacy glTF 1.0 / GLB v1 files, with textures,
per-vertex colors and material colors rendered via simple diffuse lighting.
"""
import sys
import os

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

# Disable the crashing OpenGL_accelerate Cython wrappers before any GL import.
os.environ.setdefault("PYOPENGL_USE_ACCELERATE", "0")

import numpy as np
from PySide6.QtWidgets import QApplication, QMainWindow, QWidget, QLabel, QVBoxLayout
from PySide6.QtOpenGLWidgets import QOpenGLWidget
from PySide6.QtCore import Qt, QEvent

from glb_loader import load_model, normalize_parts
from glb_render import setup_lighting, draw_parts


class GLBWidget(QOpenGLWidget):
    def __init__(self, parent=None):
        super().__init__(parent)
        self.parts = []
        self.rotation_x = -25.0
        self.rotation_y = 30.0
        self.zoom = 1.0
        self.base_distance = 2.8
        self.pan_x = 0.0
        self.pan_y = 0.0
        self.last_x = 0
        self.last_y = 0
        self.dragging = False
        self.panning = False
        self.tex_cache = {}

    def load_glb(self, filepath):
        parts = load_model(filepath)
        normalize_parts(parts, fit=1.0)
        self.parts = parts
        total_v = sum(len(p["vertices"]) for p in parts)
        print(f"Loaded {total_v} vertices in {len(parts)} part(s)")

    def initializeGL(self):
        setup_lighting()
        from OpenGL import GL
        GL.glClearColor(0.06, 0.07, 0.09, 1.0)

    def resizeGL(self, width, height):
        from OpenGL import GL
        GL.glViewport(0, 0, width, height)
        GL.glMatrixMode(GL.GL_PROJECTION)
        GL.glLoadIdentity()
        h = max(1, height)
        aspect = width / h
        fov = 45.0 * np.pi / 180.0
        near, far = 0.1, 200.0
        top = near * np.tan(fov / 2.0)
        right = top * aspect
        GL.glFrustum(-right, right, -top, top, near, far)
        GL.glMatrixMode(GL.GL_MODELVIEW)

    def paintGL(self):
        from OpenGL import GL
        GL.glClear(GL.GL_COLOR_BUFFER_BIT | GL.GL_DEPTH_BUFFER_BIT)
        GL.glLoadIdentity()

        cam = self.base_distance * self.zoom
        GL.glTranslatef(self.pan_x, self.pan_y, -cam)
        GL.glRotatef(self.rotation_x, 1, 0, 0)
        GL.glRotatef(self.rotation_y, 0, 1, 0)

        self._draw_grid()
        draw_parts(self.parts, self.tex_cache)

    def _draw_grid(self):
        from OpenGL import GL
        GL.glDisable(GL.GL_LIGHTING)
        GL.glColor3f(0.18, 0.20, 0.24)
        GL.glLineWidth(1.0)
        GL.glBegin(GL.GL_LINES)
        n = 12
        step = 0.16
        y = -0.55
        for i in range(-n, n + 1):
            GL.glVertex3f(i * step, y, -n * step)
            GL.glVertex3f(i * step, y, n * step)
            GL.glVertex3f(-n * step, y, i * step)
            GL.glVertex3f(n * step, y, i * step)
        GL.glEnd()
        GL.glEnable(GL.GL_LIGHTING)

    def mousePressEvent(self, event):
        if event.button() == Qt.LeftButton:
            self.dragging = True
            self.last_x = event.position().x()
            self.last_y = event.position().y()
        elif event.button() in (Qt.RightButton, Qt.MiddleButton):
            self.panning = True
            self.last_x = event.position().x()
            self.last_y = event.position().y()

    def mouseReleaseEvent(self, event):
        self.dragging = False
        self.panning = False

    def mouseMoveEvent(self, event):
        px = event.position().x()
        py = event.position().y()
        dx = px - self.last_x
        dy = py - self.last_y
        self.last_x = px
        self.last_y = py
        if self.dragging:
            self.rotation_y += dx * 0.5
            self.rotation_x += dy * 0.5
            self.update()
        elif self.panning:
            scale = 0.002 * self.base_distance * self.zoom
            self.pan_x += dx * scale
            self.pan_y -= dy * scale
            self.update()

    def wheelEvent(self, event):
        factor = 1.15 if event.angleDelta().y() > 0 else 1.0 / 1.15
        self.zoom = min(max(self.zoom * factor, 0.15), 8.0)
        self.update()

    def reset_view(self):
        self.rotation_x = -25.0
        self.rotation_y = 30.0
        self.zoom = 1.0
        self.pan_x = 0.0
        self.pan_y = 0.0
        self.update()


class MainWindow(QMainWindow):
    def __init__(self, filepath):
        super().__init__()
        self.setWindowTitle(f"GLB Viewer - {os.path.basename(filepath)}")
        self.showFullScreen()

        central = QWidget()
        self.setCentralWidget(central)
        layout = QVBoxLayout(central)
        layout.setContentsMargins(0, 0, 0, 0)
        layout.setSpacing(0)

        self.gl_widget = GLBWidget()
        self.gl_widget.load_glb(filepath)
        layout.addWidget(self.gl_widget, 1)

        total_v = sum(len(p["vertices"]) for p in self.gl_widget.parts)
        total_f = sum(len(p["faces"]) for p in self.gl_widget.parts)
        self.info_label = QLabel(
            f"{os.path.basename(filepath)}  |  {total_v:,} verts / {total_f:,} faces  |  "
            "Drag: rotate · Right-drag: pan · Scroll: zoom · R: reset · ESC: close"
        )
        self.info_label.setStyleSheet(
            "color:#aab; font-size:14px; padding:10px; background:rgba(0,0,0,0.55);"
        )
        self.info_label.setAlignment(Qt.AlignCenter)
        layout.addWidget(self.info_label)

        self.gl_widget.setFocusPolicy(Qt.StrongFocus)
        self.gl_widget.installEventFilter(self)

    def eventFilter(self, obj, event):
        if event.type() == QEvent.KeyPress:
            if event.key() == Qt.Key_Escape:
                self.close()
            elif event.key() == Qt.Key_R:
                self.gl_widget.reset_view()
        return super().eventFilter(obj, event)


def main():
    if len(sys.argv) < 2:
        print("Usage: glb-viewer <file.glb>")
        sys.exit(1)
    filepath = sys.argv[1]
    if not os.path.exists(filepath):
        print(f"File not found: {filepath}")
        sys.exit(1)

    app = QApplication(sys.argv)
    window = MainWindow(filepath)
    window.showFullScreen()
    sys.exit(app.exec())


if __name__ == "__main__":
    main()
