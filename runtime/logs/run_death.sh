#!/bin/bash
export DISPLAY=:0
export LD_LIBRARY_PATH=/tmp/opencode/step6/deb/xtd/usr/lib/x86_64-linux-gnu
XD=/tmp/opencode/step6/deb/xtd/usr/bin/xdotool
W=0x01800017
cd /tmp/opencode/step7live
rm -f death_trace.log trace_gdb.out r5_death_*.png root_r5_death_*.png
timeout 45 gdb -q -batch -p 3663951 -x /tmp/opencode/step7live/trace_death.gdb > /tmp/opencode/step7live/trace_gdb.out 2>&1 &
GPID=$!
for i in $(seq 1 80); do
  if grep -q 'ARMED' /tmp/opencode/step7live/death_trace.log 2>/dev/null; then break; fi
  if ! kill -0 $GPID 2>/dev/null; then echo 'GDB_EARLY_EXIT'; break; fi
  sleep 0.2
done
echo "ARMED_WAIT_LOOPS=$i"
grep -E 'TRACE_SESSION_START|BASELINE|ARMED' /tmp/opencode/step7live/death_trace.log | tail -5
wmctrl -i -a $W; wmctrl -i -r $W -b add,above; sleep 0.3
$XD mousemove 512 800; sleep 0.1
$XD key asciitilde
sleep 0.4
$XD type --delay 30 'Summon FX.GrenadeHeadExplosion'
sleep 0.25
$XD key Return
sleep 0.15
$XD key asciitilde
date +'TRIGGER_DONE %s.%N'
for i in $(seq -w 0 13); do
  import -window root /tmp/opencode/step7live/root_r5_death_$i.png 2>/dev/null
  convert /tmp/opencode/step7live/root_r5_death_$i.png -crop 1024x768+0+512 +repage /tmp/opencode/step7live/r5_death_$i.png 2>/dev/null
  sleep 0.45
done
date +'SHOTS_DONE %s.%N'
for k in $(seq 1 40); do
  if ! kill -0 $GPID 2>/dev/null; then break; fi
  sleep 0.25
done
if kill -0 $GPID 2>/dev/null; then
  echo 'GDB_STILL_RUNNING'
  kill -INT $GPID
  sleep 1
  kill -TERM $GPID 2>/dev/null
  sleep 1
fi
wait $GPID 2>/dev/null
echo "GPID_RC=$?"
pgrep -a -x postal2-bin || true
grep -E 'TRACE_ON|TRACE_OFF|SCRIPT_END|CONTINUE' /tmp/opencode/step7live/death_trace.log | tail -10
wc -l /tmp/opencode/step7live/death_trace.log
