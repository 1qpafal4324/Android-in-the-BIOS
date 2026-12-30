#!/system/bin/sh
(
while [ "$(getprop init.svc.bootanim)" != "running" ]; do
sleep 0.2
done

for i in $(seq 1 90); do
resetprop service.bootanim.exit 0
sleep 0.2
done

resetprop service.bootanim.exit 1
) &