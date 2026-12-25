#!/usr/bin/python3

import os
import subprocess
import time
from wayfire import WayfireSocket

RULES = {
    "bluebyt - Luciole": {"workspace": (0, 0), "geometry": (263, 67, 790, 591)},
    "Downloads - Luciole": {"workspace": (2, 0), "geometry": (244, 74, 812, 612)},
    "media - Luciole": {"workspace": (2, 2), "geometry": (268, 60, 967, 609)},
}

sock = WayfireSocket()
sock.watch(["view-mapped", "view-title-changed"])

# Launch all 3 immediately so we enter the event loop before they map
subprocess.Popen(["luciole"], start_new_session=True)
subprocess.Popen(["luciole", os.path.expanduser("~/Downloads/")], start_new_session=True)
subprocess.Popen(["luciole", "/mnt/media/"], start_new_session=True)

configured_windows = set()
deadline = time.monotonic() + 10.0  # Safety exit after 10s so it never hangs

while len(configured_windows) < len(RULES) and time.monotonic() < deadline:
    try:
        msg = sock.read_next_event()
        if not msg or msg.get("event") not in ("view-mapped", "view-title-changed"):
            continue

        view = msg.get("view", {})
        view_id = view.get("id")
        title = view.get("title", "")

        if not view_id or view_id in configured_windows:
            continue

        # Print every Luciole event so you can verify the exact title string
        if "luciole" in view.get("app-id", "").lower() or "luciole" in title.lower():
            print(f"[{msg['event']}] ID={view_id} app-id={view.get('app-id')!r} title={title!r}")

        if title in RULES:
            rule = RULES[title]
            ws_x, ws_y = rule["workspace"]
            x, y, w, h = rule["geometry"]

            print(f"MATCHED: {title!r} (ID: {view_id}) -> ws=({ws_x}, {ws_y}), geom=({x}, {y}, {w}, {h})")
            sock.set_workspace(ws_x, ws_y, view_id)
            sock.configure_view(view_id, x, y, w, h)
            configured_windows.add(view_id)

    except KeyboardInterrupt:
        break
    except Exception as e:
        print(f"Error: {e}")

print(f"Done. Configured {len(configured_windows)}/{len(RULES)} windows.")

