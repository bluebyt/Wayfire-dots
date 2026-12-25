#!/bin/sh

send_hypr() {
    python3 -c 'import os, socket, sys
s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
s.connect(f"{os.environ["XDG_RUNTIME_DIR"]}/hypr/{os.environ["HYPRLAND_INSTANCE_SIGNATURE"]}/.socket.sock")
s.sendall(sys.argv[1].encode())
print(s.recv(1024).decode())
s.close()' "$1"
}

send_hypr "dispatch exec [workspace 1 silent; float; move 278 102; size 755 511] luciole"
sleep 0.4
send_hypr "dispatch exec [workspace 3 silent; float; move 278 102; size 755 511] luciole ~/Downloads/"
sleep 0.4
send_hypr "dispatch exec [workspace 9 silent; float; move 265 102; size 895 536] luciole /mnt/media"
