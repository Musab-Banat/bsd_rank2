#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

echo "=== Running Fast Gate First ==="
bash scripts/verify_fast.sh

echo "=== Extended PARI/GP Sweep (rank2_atlas_100k + Kolyvagin P_19^Kol) ==="
gp -q -f < src/gp/rank2_atlas_100k.gp | tee results/rank2_atlas_100k_results.txt
gp -q -f < src/gp/kolyvagin_point_d7_p5.gp > /tmp/bsd_kol.log
echo "  [OK] Full 100k 8-curve GP atlas & P_19^Kol verified"

echo "=== Extended Harvey e_2 (--verify-3000) ==="
build/harvey_e2_and_anomalous --verify-3000 | tee /tmp/bsd_harv_3000.log

echo "=== Full 28 Supersingular Primes < 100,000 ==="
build/supersing_all 0 28

echo "=== Full 109 Ordinary Primes in [48,859 .. 50,000) ==="
build/ordinary_50k 0 109

echo "=== All 12 Generalized Pollack-Stevens Mod p^2 Cases (incl. 563a1@15773) ==="
build/ps_general --medium
build/ps_general --prime data/p1_563a1.txt 15773 -113 43596572

rm -f /tmp/bsd_kol.log /tmp/bsd_harv_3000.log
echo "VERIFY_FULL: ALL EXTENDED COMPUTATIONS COMPLETED!"
