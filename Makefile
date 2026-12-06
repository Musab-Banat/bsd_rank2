.PHONY: help verify-fast verify-full provenance python-check cpp-build cpp-fast lean lean-audit latex-check manifest

LEAN_ENV ?= $(HOME)/.elan/bin/lake
SHELL := /bin/bash

help:
	@echo "Targets:"
	@echo "  verify-fast   Run fast self-checks across Python, GP, C++ (AVX2+scalar), Lean 4, and LaTeX"
	@echo "  verify-full   Run extended verification including full 100k GP atlas and 50k C++ sweep"
	@echo "  provenance    Regenerate & verify P^1(F_N) tables, 28 ss primes, MTT, and 12 ps_general targets"
	@echo "  python-check  Run independent stdlib BigInt Python verification"
	@echo "  cpp-build     Compile all C++ binaries under build/"
	@echo "  cpp-fast      Run C++ selftests and fast benchmarks"
	@echo "  lean          Build BSDRank2 and Audit with 0 sorry / 0 warnings"
	@echo "  lean-audit    Print #print axioms ledger to results/lean_axioms_audit.txt"
	@echo "  latex-check   Validate paper/main.tex and paper/refs.bib structure"
	@echo "  manifest      Regenerate MANIFEST.sha256"

verify-fast:
	bash scripts/verify_fast.sh

verify-full:
	bash scripts/verify_full.sh

provenance:
	gp -q -f < src/gp/export_and_verify_inputs.gp

python-check:
	python3 src/python/crosscheck_independent.py

cpp-build:
	mkdir -p build
	g++ -O3 -march=native -pthread src/cpp/hunt_sibling.cpp -o build/hunt_sibling
	g++ -O3 -march=native -pthread src/cpp/harvey_e2_and_anomalous.cpp -o build/harvey_e2_and_anomalous
	g++ -O3 -march=native -pthread src/cpp/supersing_all.cpp -o build/supersing_all
	g++ -O3 -march=native -pthread src/cpp/ordinary_50k.cpp -o build/ordinary_50k
	g++ -O3 -march=native -pthread src/cpp/ps_general.cpp -o build/ps_general
	g++ -O3 -march=native -pthread src/cpp/ps_16231.cpp -o build/ps_16231

cpp-fast: cpp-build
	build/supersing_all --selftest
	build/ordinary_50k --selftest
	build/ps_general --fast

lean:
	timeout --kill-after=5s 900s $(LEAN_ENV) build BSDRank2 Audit

lean-audit: lean
	$(LEAN_ENV) env lean lean/Audit.lean > results/lean_axioms_audit.txt
	@cat results/lean_axioms_audit.txt

latex-check:
	@python3 -c 'import re, sys; tex=open("paper/main.tex").read(); bib=open("paper/refs.bib").read(); keys=set(re.findall(r"@\w+\{([^,]+),", bib)); cites=set(k.strip() for m in re.findall(r"\\cite[^{]*\{([^}]+)\}", tex) for k in m.split(",")); labels=set(re.findall(r"\\label\{([^}]+)\}", tex)); refs=set(re.findall(r"\\(?:eq)?ref\{([^}]+)\}", tex)); assert tex.count("{")==tex.count("}"), "brace mismatch"; assert cites<=keys, f"missing cite keys: {cites-keys}"; assert refs<=labels, f"missing ref labels: {refs-labels}"; stack=[]; [stack.append(e) if t=="begin" else (stack.pop() if stack and stack[-1]==e else sys.exit(f"env mismatch: {t} {e} vs {stack}")) for t,e in re.findall(r"\\(begin|end)\{([^}]+)\}", tex)]; assert not stack, f"unclosed envs: {stack}"; print("LaTeX structural check PASSED:", len(cites), "citations,", len(refs), "refs,", len(labels), "labels")'

manifest:
	@find lean src data results paper web scripts Makefile README.md LICENSE CITATION.cff lakefile.toml lean-toolchain .gitignore -type f ! -name 'ps_563a1_15773.log' | LC_ALL=C sort | xargs sha256sum > MANIFEST.sha256
