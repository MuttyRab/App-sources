#!/usr/bin/env bash
# Build each Shas module on its own, one at a time, so that one kernel check runs at once.
cd "$(dirname "$0")/../.." && source ~/.elan/env
log=out/build_shas.log; : > $log
for m in $(grep '^import' BavaKama/Shas.lean | awk '{print $2}'); do
  s=$(date +%s); out=$(lake build $m 2>&1); rc=$?
  echo "$m rc=$rc $(( $(date +%s)-s ))s" >> $log
  [ $rc -ne 0 ] && echo "$out" | grep -E "error" -A6 | head -30 >> $log
done
echo ALLDONE >> $log
