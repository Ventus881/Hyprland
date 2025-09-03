#!/bin/bash

if rfkill list bluetooth | grep -q "Soft blocked: no"; then
    rfkill block bluetooth
    notify-send "Bluetooth" "Off" -i bluetooth-disabled
else
    rfkill unblock bluetooth
    notify-send "Bluetooth" "On" -i bluetooth-active
fi
