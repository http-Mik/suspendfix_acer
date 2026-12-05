#!/bin/bash
check() { return 255; }
depends() { return 0; }
install() {
    inst_hook initqueue/settled 90 "$moddir/suspendfix.sh"
}
