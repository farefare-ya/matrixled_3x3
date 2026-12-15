#!/bin/bash
ROOT=~/apsisdig
cd "$ROOT"
RUN=$(ls -d librelane/runs/RUN_* | tail -1)
OUT="$ROOT/docs/evidence"
mkdir -p "$OUT/librelane" "$OUT/sim" "$OUT/screenshots"

# 1. LibreLane: log, laporan per langkah, metrik, konfigurasi
(cd "$ROOT/$RUN" && find . -type f \( -name '*.rpt' -o -name '*.log' \
  -o -name 'metrics.csv' -o -name 'metrics.json' \
  -o -name 'resolved.json' -o -name 'config.json' \) -print0 \
  | xargs -0 cp --parents -t "$OUT/librelane/")
mkdir -p "$OUT/librelane/final"
cp -r "$ROOT/$RUN/final/gds" "$ROOT/$RUN/final/nl" "$OUT/librelane/final/" 2>/dev/null
cp librelane/config.json "$OUT/librelane/config_input.json"

# 2. Simulasi: log, gelombang, lint, layout tampilan
cp tb/*.log docs/lint*.log wave.do "$OUT/sim/" 2>/dev/null
cp tb/dump.vcd tb/dump_top.vcd dump_top.vcd "$OUT/sim/" 2>/dev/null

# 3. Versi tool dan tanggal
{ date; python --version; python -m librelane --version 2>&1 | head -2
  docker --version; iverilog -V 2>&1 | head -1; verilator --version; } \
  > "$OUT/tool_versions.txt" 2>&1

# 4. Cadangan seluruh run (di luar repo, bisa besar)
tar czf ~/librelane_run_backup_$(date +%F).tar.gz -C librelane/runs "$(basename "$RUN")"

echo "File terkumpul: $(find "$OUT" -type f | wc -l)"
du -sh "$OUT" ~/librelane_run_backup_*.tar.gz
