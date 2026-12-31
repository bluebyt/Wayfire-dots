#!/bin/bash

device_address="60:93:16:0D:F9:59"

is_connected() {
    bluetoothctl info "$device_address" | grep -q "Connected: yes"
}

connect_airpods() {
    if is_connected; then
        echo "Already connected"
    else
        echo "Connecting..."
        bluetoothctl connect "$device_address"
    fi
}

status_str() {
    if is_connected; then
        echo " Pod"
    else
        echo " Pod"
    fi
}

case "$1" in
    --connect|--toggle)
        connect_airpods
        ;;
    --status)
        status_str
        ;;
esac
