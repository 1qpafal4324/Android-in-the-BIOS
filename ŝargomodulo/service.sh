#!/system/bin/sh
MODDIR=${0%/*}
(
  while [ "$(getprop sys.boot_completed)" != "1" ]; do
    sleep 0.5
  done
  sleep 1
  am start -a android.intent.action.VIEW -d "file://$MODDIR/audio.wav" -t "audio/wav" >/dev/null 2>&1
) &
EOF