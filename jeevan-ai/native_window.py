#!/usr/bin/env python3
"""Jeevan AI — Native desktop window (WebKitGTK). No browser tabs."""
import sys, os, subprocess, threading
import gi
gi.require_version("Gtk", "3.0")
gi.require_version("WebKit2", "4.1")
from gi.repository import GLib, Gtk, WebKit2, Gdk

class JeevanWindow(Gtk.Window):
    def __init__(self):
        super().__init__(title="Jeevan AI")
        self.set_default_size(900, 650)
        self.set_position(Gtk.WindowPosition.CENTER)
        self.connect("destroy", self.on_destroy)
        self.set_border_width(0)

        scrolled = Gtk.ScrolledWindow()
        webview = WebKit2.WebView()
        webview.load_uri("http://localhost:8765")
        webview.set_vexpand(True)
        webview.set_hexpand(True)
        scrolled.add(webview)
        self.add(scrolled)
        self.show_all()

    def on_destroy(self, *args):
        Gtk.main_quit()

if __name__ == "__main__":
    win = JeevanWindow()
    Gtk.main()
