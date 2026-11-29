#!/usr/bin/env python3
import os
import subprocess
import sys
import time
from wayfire import WayfireSocket

notif_id = sys.argv[1] if len(sys.argv) > 1 else os.environ.get("id")

if notif_id:
    subprocess.run(["makoctl", "invoke", "-n", notif_id, "default"], check=False)
    time.sleep(0.1)
    subprocess.run(["makoctl", "dismiss", "-n", notif_id], check=False)

sock = WayfireSocket(allow_manual_search=True)
for view in sock.list_views():
    if view.get("app-id") == "vesktop":
        sock.set_focus(view["id"])
        break
