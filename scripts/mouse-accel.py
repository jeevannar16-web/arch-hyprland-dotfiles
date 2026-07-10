#!/usr/bin/env python3
"""Mouse motion speed multiplier using evdev + uinput."""

import sys, signal, time
from evdev import InputDevice, UInput, ecodes as e

MULTIPLIER = float(sys.argv[1]) if len(sys.argv) > 1 else 3.0
DEVICE_NAME = sys.argv[2] if len(sys.argv) > 2 else None

def find_mouse():
    import evdev
    for retry in range(10):
        devices = [evdev.InputDevice(fn) for fn in evdev.list_devices()]
        for dev in devices:
            if DEVICE_NAME and DEVICE_NAME.lower() in dev.name.lower():
                return dev
            if "YICHIP" in dev.name.upper() and "Mouse" in dev.name and "Consumer" not in dev.name:
                return dev
        for dev in devices:
            if "mouse" in dev.name.lower() and "touchpad" not in dev.name.lower():
                return dev
        time.sleep(1)
    return None

mouse = find_mouse()
if not mouse:
    print("Mouse not found after retries", file=sys.stderr)
    sys.exit(1)

print(f"Found: {mouse.name} ({mouse.path})", file=sys.stderr)
print(f"Multiplier: {MULTIPLIER}x", file=sys.stderr)

safe_caps = {
    e.EV_KEY: [e.BTN_LEFT, e.BTN_RIGHT, e.BTN_MIDDLE],
    e.EV_REL: [e.REL_X, e.REL_Y, e.REL_WHEEL, e.REL_HWHEEL],
}

ui = UInput(safe_caps, name=f"{mouse.name} (accel)", version=0x3)
mouse.grab()

running = True
def cleanup(sig, frame):
    global running
    running = False

signal.signal(signal.SIGTERM, cleanup)
signal.signal(signal.SIGINT, cleanup)

try:
    for event in mouse.read_loop():
        if not running:
            break
        if event.type == e.EV_REL:
            if event.code == e.REL_X:
                event.value = int(event.value * MULTIPLIER)
            elif event.code == e.REL_Y:
                event.value = int(event.value * MULTIPLIER)
            elif event.code in (e.REL_WHEEL, e.REL_HWHEEL):
                event.value = int(event.value * 2)
        ui.write_event(event)
        ui.syn()
except Exception as ex:
    print(f"Error: {ex}", file=sys.stderr)
finally:
    mouse.ungrab()
    ui.close()
