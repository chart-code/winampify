#!/bin/bash

# Since 2026-11-28 systemd runs this loop as its own user (unit rtl-winampify, see ~/ops/README.md).
# Run by hand as demo, it restarts that unit instead of starting a second copy.
if [ "$(id -un)" = demo ] && [ -f /etc/systemd/system/rtl-winampify.service ]; then
  exec sudo -n systemctl restart rtl-winampify
fi

while true
do
  node bin/scrape-songs.js
  sleep 1800
done