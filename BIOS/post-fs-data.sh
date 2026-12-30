#!/system/bin/sh
MODDIR=${0%/*}
(
  while [ "$(getprop init.svc.bootanim)" != "running" ]; do
    sleep 0.2
  done
  sleep 1.5
  "$MODDIR/tinyplay" "$MODDIR/audio.wav" -D 0 -d 3
) &