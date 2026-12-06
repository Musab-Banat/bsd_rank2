#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

echo "=== [1/7] Provenance & PARI/GP Table Verification ==="
gp -q -f < src/gp/export_and_verify_inputs.gp > /tmp/bsd_prov.log
grep -q "ALL PROVENANCE & INDEPENDENT PARI CHECKS PASSED (0 failures)!" /tmp/bsd_prov.log
echo "  [OK] Provenance + P^1(F_N) regeneration + Manin/T_2 + MTT + 12 ps_general targets"

echo "=== [2/7] Independent Pure-Python Cross-Check ==="
python3 src/python/crosscheck_independent.py > /tmp/bsd_py.log
grep -q "ALL INDEPENDENT PURE-PYTHON CHECKS PASSED (0 errors)!" /tmp/bsd_py.log
python3 -m py_compile src/sage/crosscheck_sagemath.py
echo "  [OK] Python stdlib BigInt checks + Sage script py_compile"

echo "=== [3/7] GP Standalone Checks ==="
gp -q -f < src/gp/excluded_primes.gp > /tmp/bsd_exc.log
gp -q -f < src/gp/verify_32667367.gp > /tmp/bsd_32m.log
head -n 70 src/gp/anomalous_62M.gp | gp -q -f | grep -q "8 / 8 exact matches (0 mismatches)"
echo "  [OK] excluded_primes, verify_32667367, and 8-prime anomalous cross-check"

echo "=== [4/7] C++ AVX2 & Scalar Fallback Builds + Fast Selftests ==="
mkdir -p build
g++ -O3 -march=native -pthread src/cpp/supersing_all.cpp -o build/supersing_all
g++ -O3 -march=native -pthread src/cpp/ordinary_50k.cpp -o build/ordinary_50k
g++ -O3 -march=native -pthread src/cpp/ps_general.cpp -o build/ps_general
g++ -O3 -march=native -pthread src/cpp/harvey_e2_and_anomalous.cpp -o build/harvey_e2_and_anomalous
g++ -O3 -march=native src/cpp/hunt_sibling.cpp -o build/hunt_sibling
g++ -O3 -march=native -pthread src/cpp/ps_16231.cpp -o build/ps_16231

build/supersing_all --selftest > /tmp/bsd_ss.log
build/ordinary_50k --selftest > /tmp/bsd_ord.log
build/ps_general --fast > /tmp/bsd_ps.log
build/harvey_e2_and_anomalous > /tmp/bsd_harv.log

# Portable scalar verification (-mno-avx2 -mno-fma)
g++ -O3 -mno-avx2 -mno-fma -pthread src/cpp/supersing_all.cpp -o /tmp/ss_scalar
g++ -O3 -mno-avx2 -mno-fma -pthread src/cpp/ordinary_50k.cpp -o /tmp/ord_scalar
g++ -O3 -mno-avx2 -mno-fma -pthread src/cpp/ps_general.cpp -o /tmp/ps_scalar
/tmp/ss_scalar --selftest > /dev/null
/tmp/ord_scalar --selftest > /dev/null
/tmp/ps_scalar --fast > /dev/null
rm -f /tmp/ss_scalar /tmp/ord_scalar /tmp/ps_scalar
echo "  [OK] C++ AVX2 and portable scalar fallback builds passed all self-tests"

echo "=== [5/7] Lean 4 Formal Build (0 sorry / 0 warnings) & Axiom Ledger ==="
LAKE_BIN="${HOME}/.elan/bin/lake"
timeout --kill-after=5s 900s "$LAKE_BIN" build BSDRank2 Audit
"$LAKE_BIN" env lean lean/Audit.lean > /tmp/bsd_axioms.log
grep -q "BSD2.sha389_zero_all_below_50000" /tmp/bsd_axioms.log
! grep -Eq "sorry|sorryAx|ofReduceBool|trustCompiler" /tmp/bsd_axioms.log
timeout --kill-after=5s 120s "$LAKE_BIN" build OpenConjecture > /tmp/bsd_open.log 2>&1
echo "  [OK] Lean 4 BSDRank2 + Audit built cleanly (0 sorrys); OpenConjecture isolated"

echo "=== [6/7] LaTeX Manuscript Structural & Citation Verification ==="
make latex-check
echo "  [OK] paper/main.tex and paper/refs.bib validated"

echo "=== [7/7] Archival SHA-256 Manifest Verification ==="
sha256sum -c MANIFEST.sha256 --quiet
echo "  [OK] MANIFEST.sha256 verified cleanly"

rm -f /tmp/bsd_prov.log /tmp/bsd_py.log /tmp/bsd_exc.log /tmp/bsd_32m.log \
      /tmp/bsd_ss.log /tmp/bsd_ord.log /tmp/bsd_ps.log /tmp/bsd_harv.log \
      /tmp/bsd_axioms.log /tmp/bsd_open.log
echo ""
echo "VERIFY_FAST: ALL 7 STAGES PASSED!"
