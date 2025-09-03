#!/bin/bash

if nmcli networking | grep -q "enabled"; then
    nmcli networking off
    notify-send "Connection lost" -i network-offline
else
    nmcli networking on
    notify-send "Connection active" -i network-online
fi
