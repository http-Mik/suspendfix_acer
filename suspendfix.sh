#!/bin/sh
ROOTUUID=94a6eba9-bf7e-4f44-9d22-53f07663c1f1
if [ ! -e /run/suspendfix.done ] && [ ! -e /dev/disk/by-uuid/$ROOTUUID ]; then
    sleep 2
    if [ ! -e /dev/disk/by-uuid/$ROOTUUID ]; then
        : > /run/suspendfix.done
        echo 0 > /sys/class/rtc/rtc0/wakealarm
        echo +4 > /sys/class/rtc/rtc0/wakealarm
        echo mem > /sys/power/state
    fi
fi
