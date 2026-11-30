#!/usr/bin/env sh
set -u
W="${SUNSHINE_CLIENT_WIDTH:-2800}"
H="${SUNSHINE_CLIENT_HEIGHT:-1752}"
FPS="${SUNSHINE_CLIENT_FPS:-120}"

killall -q krfb-virtualmonitor || true
sleep 0.5
krfb-virtualmonitor --name 'TabletEkran' --resolution "${W}x${H}" --password '123456' --port 5900 &
sleep 1.5

MODE=$(kscreen-doctor -o | sed 's/\x1b\[[0-9;]*m//g' | awk -v target="${W}x${H}" -v fps="${FPS}" '
  /^Output:/ { in_out = ($0 ~ /Virtual-TabletEkran/) }
  in_out && /Modes:/ {
    for (i = 1; i <= NF; i++) {
      if ($i ~ /^[0-9]+:[0-9]+x[0-9]+@[0-9.]+[*!]*$/) {
        split($i, a, /:/)
        split(a[2], b, /@/)
        r = b[2] + 0
        if (b[1] == target) {
          if (r >= fps - 1 && (!ge || r < ge_r)) { ge = a[1]; ge_r = r }
          if (!mx || r > mx_r) { mx = a[1]; mx_r = r }
        }
      }
    }
  }
  END { if (ge) print ge; else if (mx) print mx }
')

kscreen-doctor \
  output.Virtual-TabletEkran.position.1920,0 \
  "output.Virtual-TabletEkran.mode.${MODE:-${W}x${H}@${FPS}}" \
  output.Virtual-TabletEkran.scale.1.5 || true
