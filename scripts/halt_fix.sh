#!/bin/ash
# shellcheck shell=dash

set -eux

# Vagrant's OpenWrt guest plugin shuts down with `halt`. Since procd commit
# 9493a3d ("signal: handle SIGUSR1 as halt", in 24.10.8+ and 25.x), busybox
# halt stops the CPU without ACPI poweroff, so `vagrant halt` falls back to a
# forced shutdown. Make halt power off instead.

rm /sbin/halt
printf '#!/bin/sh\nexec /sbin/poweroff "$@"\n' > /sbin/halt
chmod +x /sbin/halt
